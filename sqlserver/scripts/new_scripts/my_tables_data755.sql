INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'S', N'standard inflection occurrence per mlexeme-pars7, found as ntword=stword        ', N'S', N'standard words (gnt.stword=parsedinfl.mword where stnst=S) are provided for every ntword in such a way that every mlemma-mart-pars7 has exactly 1.

Every occurrence with stword=ntword has one and only one occurrence of ntword=mword in parsedinfl with stnst=S and cnt>0,
	and every pars7 per mword-mart has at most one row in parsedinfl where stnst=S/Dsp
	
SELECT * from parsedinfl WHERE stnst =''S'' AND NOT mword+pars7+sslemma in (sele ntword+pars7+sslemma FROM gnt WHERE ntword=stword)
SELECT * from gnt WHERE ntword=stword AND class>'' '' AND NOT ntword+pars7+sslemma in (sele mword+pars7+sslemma FROM gnt WHERE stnst=''S'')
SELECT mlemma,mart,pars7 FROM parsedinfl WHERE stnst$''SDps'' GROUP BY mlemma,mart,pars7 HAVING count(*)>1



There are two levels of occurrence in standard words.
1. the standard inflection occurs as such: (gnt.ntword=gnt.stword where gnt.stword=parsedinfl.mword and stnst=S and cnt>0): parsedinfl.cnt>0
2. the standard inflection does not occur as such as an ntword, but it is invented as the standard inflection for some contextual, irregular or secondary inflection that does occur. (gnt.ntword<> gnt.stword ever and they are in stword-nstword in nstword.dbf). (stnst=D and cnt=0)
This is the standard form of an occurring inflection. An ntword with this parsing value occurs for this mlexeme and this is its standard form.

requirements for standard (stnst=SsD)
1. No inflection with termexcep=T or trunkexcep=T can be standard. (including full lemmas)
BROWSE LAST FOR stnst$''Ss'' AND ''T''$termexcep+trunkexcep
(if a ntword occurrence has termexcep=T or trunkexcep=T and no standard equivalent for it occurs elsewere, then a stnst=S (stword) must be invented where parsedinfl.occur=N)
2. no contextual variants or missing moveable nu (including all lemmas) stnst=CM
3. no second cjug in ppart=1 (secjug=2) (including all full lemmas)
4. no secptrunk in ppart=1 (including all full lemmas)


prefix					preftyp				prefixexcep
aug1							secaug	augexcep		aug
trunk										trunkexcep
ptrunk							secptrunk					ppart
back					btype				backexcep		backdomain
termin			lxcjug	cjug	secjug		termexcep
termin	mslxdecl	mlxdecl	decl				termexcep		(ptcdomain)
', 1);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'D', N'standard inflection of a nonstandard occurrence with no standard occurrence     ', N'S', N'An inflection of this mlemma does occur with this parsing but as a contextual or other variant variant, but not as a standard inflection.
The parsedinfl.mword with stnst=D occurs with that pars7 and sslemma in gnt.stword, but never in gnt.ntword. (parsedinfl.cnt=0 but stcnt>0)
If there is a contract form stnst=R, there is always a corresponding D form,
(because R always actually occurs in that parsing and is never standard and every occurrence has a standard form in additional to the nonstandard one):
SELECT * from parsedinfl WHERE stnst=''R'' AND NOT lemma+pars7 in (sele lemma+pars7 FROM parsedinfl WHERE stnst=''D'')
But the majority of stnst=D are not from contract verbs.

The first two sql below show occurrence by the two definitions, ntword or stword, and their corresponding stnst.
SELECT * from gnt WHERE class>'' '' AND NOT ntword+pars7+sslemma in (sele mword+pars7+sslemma FROM parsedinfl WHERE stnst$''SR2CI'')
SELECT * from gnt WHERE class>'' '' AND NOT stword+pars7+sslemma in (sele mword+pars7+sslemma FROM parsedinfl WHERE stnst$''SD'')
SELECT * from gnt WHERE class>'' '' AND NOT lemma in (sele mword FROM parsedinfl WHERE mword=lemma AND stnst$''SDsz'' AND lemml=''L'')

In a way it seems that stnst=D sould be lower case d grouped with all the rest of the kinds of parsed inflections (stnst) in parsedinfl with stnst.cnt=0 that do not occur in that parsed inflection.
However, the thinking is that there are two methods of determining occurrence, cnt for ntword and stcnt for stword, and that the stnst=D rows actually do occur and have stnst>0 if the method of count in gnt were by stword rather than by ntword, as actually programmed. Another way of viewing this is that there should be two counts, one for each definition of occurrence, either by ntword or stword.

See sqlnum=1305 requiring every nonstandard ntword-pars7 (parsedinfl.mword-pars7 where stnst$''R2CI'') to have a corresponding standard form (stnst$''SD'') in parsedinfl.
sele * from parsedinfl where stnst$''R2CI'' AND NOT mlemma+mart+pars7 in (sele mlemma+mart+pars7 FROM parsedinfl WHERE stnst$''SD'') into cursor temp1



', 2);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'R', N'regular contract inflection occurrence but not standard                         ', N'N', N'regular lemmas are only for sublexemes and their simplex, not for their full lemmas
SELECT lemmaid,stnst,count(*) FROM parsedinfl WHERE stnst$''Rr'' and not EMPTY(lemmaid) group by lemmaid,stnst


All occurrences that are not standard (stnst=S) are nonstandard (stnst=R/C/M/I) and occur in nstword.dbf with nstreas which inherits nstreas.stnst=RCMI,
	which is transferred from there to parsedinfl.
Therefore stnst for nonstandard occurrences derives directly from nstword-nstreas and is essentially definitional.
The objective SQL validation/constraint for those nstreas is found in nstreas.comment and is largely morphological.
RCMI are in a fallthrough order from least to most severe. The more severe nonstandard reason takes precedence over the less severe reason.

regular lemmas cannot be present tense/ppart=1; they are only for ppart=23456.
sele parsedinfl
BROWSE LAST FOR stnst$''Rr'' AND NOT EMPTY(lemmaid) AND tens=''P''
regular lemmas cannot be secondary conjunction
SELECT parsedinfl
BROWSE LAST FOR secjug=''2'' AND NOT EMPTY(lemml+mlemml+sslemml+mslemml)

For a discussion of the considerations of why this policy (the 7th option) of making the contract EW standard and the W regular (and especially EOMAI over OUMAI even when not lemma), see the 7 options in syntprojlog 21Oct12.', 3);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'2', N'regular second inflection occurrence but not standard                           ', N'N', N'Stmst=2 (regular but not standard) is for verbs only and only for verbs with secaug
(SELECT lxclass,count(*),MIN(secaug),MAX(trunkexcep) FROM parsedinfl WHERE stnst=''2'' GROUP BY lxclass)
But secaug is not the distinguishing factor because standard may have secaug also.

There are only a handfull of these regular non-standard inflections per mlexeme-pars7 set with stnst=2.
They all have secaug=2/9 and are seconds because there is another regular candidate for standard within the mlexeme-pars7 set that is the preferred candidate.
Secaug does not disqualify an inflection from being standard per se (many standard inflections have secaug if the set has no primary augmented occurrence), but it makes secaug infleciton a second-choice candidate behind a regular occurrence in the mlexeme-pars7 set that has the primary augment. To put it another way, lack of noncontextual variant or other nonstandard (stnst=RCI) within the mlexeme set will cause the virtual standard stword (stnst=D) to be invented by FGEGNT. And trunk or declension or conjugational variance per ppart within the lexeme will cause a new mlexeme to be created. But mere augment variance is noted in secaug and absorbed but does not cause either of these drastic classification responses by FGEGNT. Similarly, major trunkexcep or termexcep = T cannot occur in standard inflections, but augexcep, backexcep and prefexcep can. The idea here is that the inflection does not have to be perfect according to all ideals to be standard, but if it is too imperfect, it cause causes FGEGNT to create a new mlexeme or stword with stnst=D.

Standard means that this inflection is the only inflection per mlexeme-ppart-pars7 and probably per mslexeme-ppart-pars7 and that there is no trunk exception or declensional or conjugatinal variance within mslexeme-ppart. Regular is a laxer standard meaning that there is no trunk exception or declensional or conjugatinal variance within mslexeme-ppart. But there may be two different regular inflections with the same pars7. Then the one with the fewer secaug', 4);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'C', N'contextual variant inflection occurrence                                        ', N'N', N'stnst=CMI are not used for lemmas

All occurrences that are not standard (stnst=S) are nonstandard (stnst=R/C/M/I) and occur in nstword.dbf with nstreas which inherits nstreas.stnst=RCMI,
	which is transferred from there to parsedinfl.
Therefore stnst for nonstandard occurrences derives directly from nstword-nstreas and is essentially definitional.
The objective SQL validation/constraint for those nstreas is found in nstreas.comment and is largely morphological.

', 5);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'I', N'irregular inflection occurrence                                                 ', N'N', N'stnst=I is for irregular inflections in nstword with nstreas=AFHIORSTeiu

All occurrences that are not standard (stnst=S) are nonstandard (stnst=R/C/M/I) and occur in nstword.dbf with nstreas which inherits nstreas.stnst=RCMI,
	which is transferred from there to parsedinfl.
Therefore stnst for nonstandard occurrences derives directly from nstword-nstreas and is essentially definitional.
The objective SQL validation/constraint for those nstreas is found in nstreas.comment and is largely morphological.

', 6);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'q', N'nonstandard participial lemma only                                              ', N'S', N'stnst=r are always and only for regular (nonstandard) sublexeme lemmas
SELECT lemmaid,secjug,count(*),MIN(lemma),MAX(lemma) FROM parsedinfl WHERE stnst=''r'' GROUP BY lemmaid,secjug
', 7);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'p', N'standard participial lemma only                                                 ', N'S', NULL, 8);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N's', N'standard nonparticipial lemma only                                              ', N'S', N'all stnst=SRCIs needs not empty(mlemma+lemma)
stnst=s is for standard lemmas that do not occur in either sense for any of the 8 lemmas
	but they must have an occurring inflection.

', 9);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'z', N'nonstandard nonparticipial lemma only                                           ', N'S', N'stnst=z is for lemmas (other than mlemma) where mlemma is empty. All other stnst have not empty(mlemma)', 10);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'x', N'inflections that are not-standard and do not occur in the NT                    ', N'N', NULL, 11);

INSERT INTO [stnst] ([STNST], [DESCR], [STNSTM], [COMMENT], [ROWORD]) VALUES (N'y', N'lemmas with no inflections in the NT                                            ', N'S', NULL, 12);

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'dI', N'd', N'I', 3176, 1, N'1 mood=I,mclauftyp=d: Indicative naturally defaults to declarative
2. mood=S,mclauftyp=d: However, subjunctive with OU MJ is also declarative
3 mood=I,mclauftyp=m: However second person future indicative is also used as imperative.
Note the similarity between future and subjunctive, which also defaults to modal imperative.
8,9 Subjunctive or optative main clauses go to interrogative if they have an interrogative word in the unit.
7,10,11 Indicative main clauses go to interrogative, rhetorical or exclamatory if they have an innterrogative word in the unit.
*see takeoff on sqlnum=1600.
*see qmarkimarker.prg to determine the two triggers for all interrogative
Relative and subordinator clauses may not contain an interrogative word. I.e. clauses with interrogative words must be main or relative interrogative.
Interrogative relative clauses must contain  an interrogative word, at least a distal one.



sele a.claustyp,a.mood,a.mclauftyp,count(*) from gnt a INNER JOIN gnt b ON a.gntnum=b.mcptr AND a.claustyp=''M'' AND a.periodcmpl=''P'' AND NOT ''FRAG''$b.phras2 INNER JOIN lexeme l ON b.lemma=l.lemma AND l.interrogat=''I'' where NOT ISNULL(b.lemma) and  a.mclauftyp$''qxr'' group by a.claustyp,a.mood,a.mclauftyp into cursor temp1 



8 mood=S,mclauftyp=q
9 mood=O,mclauftyp=q	Subjunctive or optative main clauses go to interrogative if they have an interrogative word in the unit.
7,10,11 mood=I,mclauftyp=q/r/x
Indicative main clauses go to interrogative, rhetorical or exclamatory if they have an innterrogative word in the unit.
*see takeoff on sqlnum=1600.
*see qmarkimarker.prg to determine the two triggers for all interrogative
Relative and subordinator clauses may not contain an interrogative word. I.e. clauses with interrogative words must be main or relative interrogative.
Interrogative relative clauses must contain  an interrogative word, at least a distal one.
');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'dS', N'd', N'S', 12, 2, N'Normally a delcarative main clause must be indicative.


sqlnum=1595 shows that subjunctive with OU-MJ MUST be declarative or interrogative
sele a.* from gnt a,gnt b, gnt c where a.claustyp=''M'' AND a.gntnum=b.hdptr AND a.gntnum=c.hdptr AND a.mood=''S'' AND b.negmo=''O'' AND c.negmo=''M'' AND NOT a.mclauftyp$''dq'' into cursor temp1
This error indicates that even though the verb is OU MJ subjunctive, it''s main clause type is not coded as declarative or interrogative.
(However it is only coded as interrogative if there is an interrogative marker (including the editor''s question mark)

alternate form
sele a.* from gnt a left outer join gnt b on a.gntnum=b.hdptr and b.negmo=''O'' left outer join gnt c on a.gntnum=c.hdptr and c.negmo=''O'' where not ISNULL(a.gntnum) and not ISNULL(c.gntnum) and  a.claustyp=''M'' AND a.mood=''S'' AND  not a.mclauftyp$''dq'' into cursor temp1


sqlnum=1596 shows that subjunctive main clause MUST be declarative if two condiitons are met.
sele a.* from gnt a left outer join gnt b on a.gntnum=b.hdptr and b.negmo=''O''left outer join gnt c on a.gntnum=c.hdptr and c.negmo=''O'' where (ISNULL(a.gntnum) or ISNULL(c.gntnum)) and  a.claustyp=''M'' AND a.mood=''S'' AND a.mclauftyp$''d'' and a.report<>''DOMC'' into cursor temp1
Main Clause type is correlated with finite mood.
There are two uncommon conditions under which a subjenctive main clause may be delcarative
	OU MJ
	report=DOMC

This error indicates that a subjunctive main clause type is coded mistakenly as declarative even though these two conditions are not met.
');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'mI', N'm', N'I', 20, 3, N'No indicative is imperative except second person future
sele * from gnt where mood=''I'' AND mclauftyp=''m'' AND not tens+pers=''F2'' into cursor temp1
');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'mS', N'm', N'S', 52, 4, N'Subjunctive mood on a main clause defaults to imperative. Subjunctive is primarily for subordinate clauses.
When a main clause is subjunctive it is imperative in the broad sense of let-it-be or should as given in the third person imperative.
Subjunctives in Greek are regularly equivalent to modal subjunctives in English, could, would, should, might 
(Modal can, will, shall, may, must is indicative).
English modals lack s and ed inflections and participles and past tenses and omit the to on the infinitive they govern, but four of them have preserved distinct subjunctives, unlike other English verbs.
The nonindicative Greek finite moods, subjunctive, optative, imperative are roughly equivalent to english modals could, would, should, might, must.

Of the 49 subjunctive main imperative, 22 are mandatory negative aorist second/third person with the MJ netative without OU MJ.
SELECT * from gnt WHERE mood=''S'' AND claustyp=''M'' AND mclauftyp=''m'' AND pers$''32'' AND tens=''A'' AND gntnum in (sele hdptr FROM gnt WHERE negmo=''M'') AND NOT gntnum in (sele hdptr FROM gnt WHERE negmo=''O'')

(subjunctive is the default way to render the negative aorist imperative)
SELECT pers,mood,count(*) FROM gnt WHERE mclauftyp=''m'' GROUP BY pers,mood

');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'mM', N'm', N'M', 482, 5, N'Finite verbs with imperative mood must have the imperative main clause type
	except for the word AGE, which has become fossilized to an interjection with an exclamatory main clause type.
see sqlnum=1598
	');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'mO', N'm', N'O', 12, 6, N'Optstive in a main clause is similar to third person imperative, "let it be", "may it be". Optative is almost entirely third person.
Optative is sometimes considered exclamatory in MJ GENOITO. However exclamatory is subjective, depending on the volume of the voice, which is not heard in writing.
In GNTGC, main optative is always imperative in the broad third person sense unless it is made interrogative by an interrogative marker or question mark.
Subjunctive and Optative are unusual in main clauses.
');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'qI', N'q', N'I', 295, 7, N'7,10,11 mood=I,mclauftyp=q/r/x
Indicative main clauses go to interrogative, rhetorical or exclamatory if they have an innterrogative word in the unit.
Any indicative, subjunctive or optative becomes interrogative (or possibly rhethrical or exclamatory) if it ends with a question mark (;) or includes an interrogative dependent.
(gnt.interrog=I is generated by lexeme.interrogat=I.)
There are 14 SQL''s regulating interrogatives.
');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'qS', N'q', N'S', 10, 8, N'see comment under interogative-indicative
8 mood=S,mclauftyp=q
9 mood=O,mclauftyp=q	Subjunctive or optative main clauses go to interrogative if they have an interrogative word in the unit.
');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'qO', N'q', N'O', 1, 9, N'8 mood=S,mclauftyp=q
9 mood=O,mclauftyp=q	Subjunctive or optative main clauses go to interrogative if they have an interrogative word in the unit.
see comment under interogative-indicative');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'xI', N'x', N'I', 14, 10, N'see comment under interogative-indicative
7,10,11 mood=I,mclauftyp=q/r/x
Indicative main clauses go to interrogative, rhetorical or exclamatory if they have an innterrogative word in the unit.
');

INSERT INTO [mctypmood] ([MCTYPMOOD], [MCLAUFTYP], [MOOD], [CNT], [ROWORD], [COMMENT]) VALUES (N'rI', N'r', N'I', 32, 11, N'see comment under interogative-indicative
7,10,11 mood=I,mclauftyp=q/r/x
Indicative main clauses go to interrogative, rhetorical or exclamatory if they have an innterrogative word in the unit.

');

INSERT INTO [mood] ([MOOD], [MOODTYP], [MDESC], [CLASS], [CNT], [PCT], [ROWORD], [COMMENT], [TENSES]) VALUES (N'I', N'i', N'indicative          ', N'f', 16238, 56, 1, NULL, N'PIFARL');

INSERT INTO [mood] ([MOOD], [MOODTYP], [MDESC], [CLASS], [CNT], [PCT], [ROWORD], [COMMENT], [TENSES]) VALUES (N'S', N'f', N'subjunctive         ', N'f', 1883, 7, 2, N'Subjunctive is primarily a subordinator clause mood, not a main clause mood.
Note that 33% of gnt subordinator clause are subjunctive, but only 3% of main clauses are subjunctive.
In subordinator clauses, subjunctive is usually determined by the subordinator.
There are 13 subordinators that govern subjunctive:
	AN, EAN, EPAN, OTAN	ever
	ACRI, MECRI, EWS 		prepositional subordinators
	MJ, MJPOTE				negative lest
	INA, OPWS				purpose, result
	OSAKIS
	JNIKA
(SELECT a.lemma,count(*) from gnt a,gnt b,subordmood c WHERE a.gntnum=b.hdptr AND b.hfunc=''P'' AND a.lemma=c.lemma GROUP BY a.lemma)	

However occasionally other subordinator clauses can be made subjunctive or optative by AN/EAN.
AN/EAN are always subjunctive (even in relative and interrogative relative clauses) except AN governs indicative in the contrary-to-fact apodosis.

There are only three conditions under which subjunctive may occur in main clauses
1. the negative aorist subjunctive substitute for the negative aorist imperative.
2. the first person subjunctive imperative (LET US or I should) analogous to the third person imperative, since the imperative lacks the first person,
	(or more probabably the first person imperative uses the same form as the first person subjunctive)
3. the rare elliptical adverbial INA (forrunner of the modern imperative and infinitival NA) which operates as a subordinate imperative.

16% of interrogative relative clauses are subjunctive and 7% of relative clauses are subjunctive
These subjunctive clauses contain an indefinite word like AN, EAN, POU, PWS.



SELECT claustyp,count(*),sum(IIF(mood=''S'',1,0))as subj,ROUND(sum(IIF(mood=''S'',1,0))*100/count(*),0) as pct FROM gnt WHERE class=''f'' AND hdptr>0 AND claustyp>'' '' GROUP BY claustyp
', N'PAR   ');

INSERT INTO [mood] ([MOOD], [MOODTYP], [MDESC], [CLASS], [CNT], [PCT], [ROWORD], [COMMENT], [TENSES]) VALUES (N'M', N'f', N'imperative          ', N'f', 1721, 6, 3, NULL, N'PAR   ');

INSERT INTO [mood] ([MOOD], [MOODTYP], [MDESC], [CLASS], [CNT], [PCT], [ROWORD], [COMMENT], [TENSES]) VALUES (N'O', N'f', N'optative            ', N'f', 70, 0, 4, NULL, N'PA    ');

INSERT INTO [mood] ([MOOD], [MOODTYP], [MDESC], [CLASS], [CNT], [PCT], [ROWORD], [COMMENT], [TENSES]) VALUES (N'N', N'n', N'infinitive          ', N'n', 2305, 8, 5, NULL, N'PFAR  ');

INSERT INTO [mood] ([MOOD], [MOODTYP], [MDESC], [CLASS], [CNT], [PCT], [ROWORD], [COMMENT], [TENSES]) VALUES (N'P', N'p', N'participle          ', N'p', 6720, 23, 6, NULL, N'PFAR  ');

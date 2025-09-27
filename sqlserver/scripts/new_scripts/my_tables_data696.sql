INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'MORIG', N'dummy self-refer. specific substantiv mult-occur origininal indiv (in refnam)                                           ', 0, N'multioc origin  ', N'0', N'N', N'N', N'this refptr=gntnum matches refw.lemid where HINSTCNT=M (and refw.lemprofil=gnt.lemprofil)
This is the identity row for the specific named individual sourse. No reference propagation has occurred yet.
MORIG is not a reference at all. It is just an identifier in gnt that this word and row is the original source of the identity individual in refnam.dbf
', 0.7, 102, 1, 1);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'SORIG', N'dummy self-refer. specific substantive single-occur individual original in refnam                                       ', 0, N'sgl-occ namsor  ', N'0', N'N', N'N', N'this refptr=gntnum matches refw.lemid where HINSTCNT=blank (and refw.lemprofil=gnt.lemprofil)
This is the identity row for the specific named individual sourse. No reference propagation has occurred yet.
SORIG is not a reference at all. It is just an identifier in gnt that this word and row is the original source of the identity individual in refnam.dbf', 0.3, 41, 0, 2);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'MCOPY', N'a copy (later instance) of the same original lemprofil and same refid                                                   ', 1, N'copy-synonym    ', N's', N'N', N'N', N'MCOPY is an original reference in to the original lemprofil (even with the original drel or erel extension if any).
For all intents and purposes it is the same as MORIG.
But for MCOPY the gntnum<>refptr.
This is a subsequent instance of the original lemprofil.
In that sense, the gntnum refers to the refptr (which is the refnam.refid, which is the unique permanent (SSN) number assigned to the specific named individual)

Any COPY is an anaphor.
COPY in MCOPY and GCOPY means that the anaphor lemprofil is the same as the source lemprofil.', 10.0, 1379, 9, 3);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'MSYNN', N'a synonym of a multi-occurance original                                                                                 ', 1, N'copy-synonym    ', N's', N'N', N'N', N'MSYNN is a synonym for the original specific named individual.  The synonym too is an individual proper name 
(unlike Lord, which is an epithet with refrel=EPITH, which is a stage 3 generic reference to a specific named individual).
In refnam.dbf, MORIG and MSYNN have the same refid (individual SSN) but different lemprofil and refnam.lemid).

What is the predictor in refnam that the lemma will receive the MSYNN refrel in gnt.dbf?

SELECT synonym,refrel,count(*) FROM refnam a,gnt b WHERE a.refid=b.refptr AND a.lemprofil=b.lemprofil GROUP BY synonym,refrel

refnam.synonym=S  is the predicter of gnt.refrel=MSYNN.

It is possible for MSYNN to have homonyms also (the lemprofil but not the refptr/refid refers to another specific named individual)', 2.3, 299, 2, 4);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'EPITH', N'generic epithet for named individual (variant of grefn)                                                                 ', 2, N'generic ref spec', N's', N'G', N'N', N'Epithets (relref=EPITH) are a special case of refrel=GREFN (where a generic anaphor refers to a specific named individual).
Epithets are frequently appositives or predicate nominatives.
When they are used inthis manner, they do not need to be coded in gnt, although they may.
The essential use of EPITH is for instances where the epethet stands for the specific named source, which is not explicit in that context.
If the epithet is upper case, it has refrel=EPITU.

Occasionally, an epithet is widely recognized to always refer to a specific individual.
	DIABOLOS=SATANAS
	BAPTISTJS=IWANNJS
In those cases, the epithet becomes a synonym (refrel=MSYNN) in refnam.', 2.9, 389, 2, 5);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'GREFN', N'the generic noun (e.g. GUNJ) refers to a specific named individual                                                      ', 2, N'generic ref spec', N's', N'G', N'N', NULL, 0.8, 81, 0, 6);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'EPITU', N'generic epithet for named individual (variant of grefn) upper case                                                      ', 2, N'generic ref spec', N's', N'G', N'N', N'EPITU is different from EPITH in that its source is upper case.
EPITH differs from MYSYNN in 2 ways.
1. it is generic (anaclass=G. not a specific individual name in refnam) whereas anaclass=N for MSYNN.
2. the same lemprofil may refer to other individuals, whereas the MSYNN with that refptr-refid can only refer to one individual.
', 0.1, 11, 0, 7);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'GCOPY', N'a copy (later instance) of the same lemprofil and same generic original                                                 ', 3, N'copy-synonym    ', N's', N'G', N'G', N'GCOPY is a copy of a generic original in gnt (anaclass=G and srcclass=G).
That is, the gntnum<>refptr, but the lemprofil of the anaphor and the immediate source are identical.
In practice, the original source lemprofil is also identical.
In that respect, it is like MCOPY for MORIG.
[GORIG has been dropped.]
However, GCOPY is different  from MCOPY in that "GORIG" the immediate original in gcverse is unmarked! (refrel=blank for the source row).
Why is the generic original unmarked?
Generic originals must each be determined in context in the referencing process. 
And they could change with a referencing review. They are not fixed like SORIG and MORIG.
And they are uncompleted and gradually developed, unlike SORIG and MORIG which are completed for the whole NT already.
"GORIG" can be identified programmatically.
But it is a maintenance nuicance to mark them during development.

SELECT osrcclass,count(*) FROM temp4 WHERE orefptr<>gntnum AND olemprofil>'' '' AND orefptr>9 AND NOT orefptr in (sele refid FROM refnam) GROUP BY osrcclass
SELECT olemprofil,osrcclass,count(*) FROM temp4 WHERE orefptr<>gntnum AND olemprofil>'' '' AND orefptr>9 and osrcclass$''GO'' AND NOT orefptr in (sele refid FROM refnam) GROUP BY olemprofil,osrcclass into cursor goriglemprofil

*gorig.dbf analogous to refnam.dbf
SELECT olemprofil,osrcclass,orefptr,count(*) FROM temp4 WHERE orefptr<>gntnum AND olemprofil>'' '' AND orefptr>9 and osrcclass$''GO'' AND NOT orefptr in (sele refid FROM refnam) GROUP BY olemprofil,osrcclass,orefptr into cursor gorig

Any COPY$refrel/erel is just a special anaphor whose lemprofil is the same as its source.
COPY in MCOPY and GCOPY means that the anaphor lemprofil is the same as the source lemprofil.
Any generic or specific anaphor other than THE original, that has the same lemprofil as its source, has COPY in its refrel.
SELECT a.refrel from gnt a, gnt b WHERE a.srcptr>0 AND a.srcptr=b.gntnum AND a.lemprofil=b.lemprofil AND NOT ''COPY''$ a.refrel AND NOT ''ORIG''$ a.refrel AND a.anaclass$''NG''
(pronouns may refer to the same pronomial lemprofil. verbs may refer to participles or even any verb with the same lemprofil).

', 3.1, 406, 2, 8);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'GREFG', N'a generic epithet of a generic original                                                                                 ', 3, N'copy-synonym    ', N's', N'G', N'G', N'GCOPY has a.lemma=b.lemma (the original usually has refrel=blank)
GREFG has a.lemma<>b.lemma
', 0.7, 96, 1, 9);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'DEICT', N'this substantival is modified by a deictic demonstrative (no antecedent)                                                ', 3, N'copy-synonym    ', N's', N'G', N'G', NULL, 0.7, 20, 0, 10);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'GREFO', N'a generic substantive refers to an individual pronoun (often partitive)                                                 ', 3, N'copy-synonym    ', N's', N'G', N'O', NULL, 0.1, 5, 0, 11);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'GREFV', N'a generic substantive refers to a clause                                                                                ', 3, N'copy-synonym    ', N's', N'G', N'V', NULL, 0.4, 59, 0, 12);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'GREFI', N'a generic ANQRWPOS refers to indefinite source                                                                          ', 3, N'copy-synonym    ', N'i', N'G', N'I', NULL, 0.1, 43, 0, 13);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'GREFX', N'a generic substantive refers to an unclassed word                                                                       ', 3, N'copy-synonym    ', N's', N'G', N'x', NULL, NULL, 2, 0, 14);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'OANAN', N'pronominal anaphor referes to a specific named (refnam) antecedent                                                      ', 4, N'pronominal      ', N's', N'O', N'N', NULL, 12.1, 1686, 10, 15);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'OANAG', N'pronominal anaphor referes to a generic antecedent                                                                      ', 4, N'pronominal      ', N's', N'O', N'G', NULL, 8.7, 1404, 8, 16);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'OANAO', N'pronominal anaphor referes to an intermediate pronomial antecedent                                                      ', 4, N'pronominal      ', N's', N'O', N'O', NULL, 1.4, 273, 2, 17);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'OCOPY', N'pronominal anaphor referes to an intermediate pronomial antecedent, same lemprofil                                      ', 4, N'pronominal      ', N's', N'O', N'O', N'OCOPY  (similar to OANAO, but lemprofil=lemprofil and  (source.srcptr=0 or source.srcptr=source.gntnum)
Normally a pronoun is not an original (srcptr=0 or srcptr=gntnum) pointed to by an anaphor.
In the few cases that it is, the anaphor lemprofil is usually different from the source lemprofil.
In the rare case that a pronomial anaphor points to the same original, it is OCOPY', 0.0, 2, 0, 18);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'OANAV', N'pronominal anaphor referes to a verbal (clausal) antecedent                                                             ', 4, N'pronominal      ', N's', N'O', N'V', NULL, 1.2, 335, 2, 19);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'OANAI', N'this substantive pronoun (not anaphor) has an indefinite (no) antecedent                                                ', 4, N'indefinite      ', N'i', N'O', N'I', NULL, 9.5, 1287, 8, 20);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'OANAX', N'pronominal anaphor (e.g. TOUT ESTIN) referes non-verbal non-substantive antecedent                                      ', 4, N'pronominal      ', N's', N'O', N'x', N'Normally, and X at the end of refrel means any srcclass (NGOV).
But in this particular case, it means srcclass=x (lower case),
	which means that the source is not a reference class word at all (never serves as an anaphor).
	', 0.0, 5, 0, 21);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'SUBJN', N'the immediate subject of the verb is a specific named individual                                                        ', 5, N'subject         ', N'c', N'V', N'N', NULL, 14.8, 2454, 15, 22);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'SUBJE', N'this present participle is an epithet for the named subject                                                             ', 5, N'subject         ', N'c', N'V', N'N', NULL, NULL, 10, NULL, 23);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'SUBJG', N'the immediate subject of the verb is a generic individual                                                               ', 5, N'subject         ', N'c', N'V', N'G', N'unlike substitution (sep=s), subjects have conditional substitution (sep=c).
That means that the subject may be declared as such in the sentence (report=SUBJ),
	or it may be implicit in the sentence (like sep=p).
Whether the subject is explicit in the sentence or external to the sentence,
	the referenced word gntnum is the individual identity of the subject, not just the lemprofil word.

That means that the subject of the verb may be implicit (like sep=e),
	or it may be explicit, (a dependent of the word, like sep=p)', 16.4, 2919, 17, 24);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'SUBJO', N'the immediate subject of the verb is a pronoun                                                                          ', 5, N'subject         ', N'c', N'V', N'O', NULL, 9.2, 1663, 10, 25);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'SUBJV', N'the subject of the verb is a finite substantive clause in the sentence                                                  ', 5, N'subject         ', N'c', N'V', N'V', NULL, 1.5, 920, 6, 26);

INSERT INTO [refrel] ([REFREL], [DESCRIP], [STAGE], [STAGENAM], [SEP], [ANACLASS], [SRCCLASS], [COMMENT], [PCTINGCVER], [CNT], [PCT], [ROWORD]) VALUES (N'SUBJI', N'this verb (finite/infinite) has an indefinite(no) subject (one/they/who/what)                                           ', 5, N'indefinite      ', N'i', N'V', N'I', NULL, 4.0, 607, 4, 27);

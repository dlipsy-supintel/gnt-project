INSERT INTO [syntxconstr] ([PRGNUM], [CONSTRNUM], [CONSTRAINT], [COMMENT]) VALUES (1, 1, N'sgapjust_99_needs_DE_GAR_OUN_TE_MEN               ', N'sgapjust=99 means that the clause subject is gapped only by one or more postpositive conjunctions:
DE_GAR_OUN_TE_MEN.
if sgapjust=99, the structure must have only such gaps.
This is a manual review to see that the structure is coded correctly.
');

INSERT INTO [syntxconstr] ([PRGNUM], [CONSTRNUM], [CONSTRAINT], [COMMENT]) VALUES (1, 2, N'subject_gapped_by_DE_etc_needs_sgapjust_99        ', N'sgapjust=99 means that the clause subject is gapped only by one or more postpositive conjunctions:
DE_GAR_OUN_TE_MEN.
syntxprg1 detects such insignivicant gaps and requires 99 to be entered.
This is a manual review to see that the structure is coded correctly.

constrnum=1,2 are converse.
');

INSERT INTO [syntxconstr] ([PRGNUM], [CONSTRNUM], [CONSTRAINT], [COMMENT]) VALUES (1, 3, N'claus_subj_only_1_gap_besides_postpart            ', N'It is a striking result that the clause subject only allows one gap at most (besides the postpartitive conjunctions DE, GAR, OUN, TE, MEN)
The subject is the most significant structure in the clause, being one of the two main parts, with the predicate,
which is a semi-structure.
Other structures, e.g. the DO in RM 1:11, have more than one gap.');

INSERT INTO [syntxconstr] ([PRGNUM], [CONSTRNUM], [CONSTRAINT], [COMMENT]) VALUES (1, 4, N'these_subjects_need_manual_sgapjust               ', N'The reasons for gaps in subjects are listed in sgapjust.dbf. They are 2 kinds:
manual=a (automatic) most of them
manual=m (manual) a few of them
These reasons are entered manually in gcvers5.sgapjust for every clause subject (see sqlnum=453,454)
syntprg1 detects which gapped subjects fit the manual and automatic categores and requires the gcvers5.sgapjust to match. It would be possible to create additional constraints to verify the correct code, but the main thing is to see which ones are postpositive only 57%, regular (automatic 36%) and which are irregular (maual, a small percent 7%)
SELECT manual,count(*),ROUND(count(*)/2.91,0) as pct FROM gcvers5 a, sgapjust b WHERE a.sgapjust=99 AND a.sgapjust=b.sgapjust GROUP BY manual

');

INSERT INTO [syntxconstr] ([PRGNUM], [CONSTRNUM], [CONSTRAINT], [COMMENT]) VALUES (1, 5, N'these_subjects_need_automatic_sgapjust            ', N'The reasons for gaps in subjects are listed in sgapjust.dbf. They are 2 kinds:
manual=a (automatic) most of them
manual=m (manual) a few of them
These reasons are entered manually in gcvers5.sgapjust for every clause subject (see sqlnum=453,454)
syntprg1 detects which gapped subjects fit the manual and automatic categores and requires the gcvers5.sgapjust to match. It would be possible to create additional constraints to verify the correct code, but the main thing is to see which ones are postpositive only 57%, regular (automatic 36%) and which are irregular (maual, a small percent 7%)
SELECT manual,count(*),ROUND(count(*)/2.91,0) as pct FROM gcvers5 a, sgapjust b WHERE a.sgapjust=99 AND a.sgapjust=b.sgapjust GROUP BY manual
');

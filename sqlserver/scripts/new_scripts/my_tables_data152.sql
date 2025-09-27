INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'b', N'plural neuter subject with singular verb                                                                                ', N'D', N'SUBJ ', N'P', N'S', N'gnt.numbexcep is coded on the subject', 1, 96, 35);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'O', N'singular OCLOS/PLJQOS subjectof plural verb                                                                             ', N'D', N'SUBJ ', N'S', N'P', NULL, 5, 2, 1);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'T', N'plural non neuter conjunct subject of a singular verb , usually tack-ons                                                ', N'D', N'SUBJ ', N'P', N'S', NULL, 3, 26, 9);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'A', N'singular circumstantial participe (report=CIRPT) on a plural verb to tackon subj                                        ', N'D', N'CIR  ', N'S', N'P', N'report=CIRPT singular circumstantial participle on plural verb with tack-on subject (each) ', 14, 4, 1);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'J', N'proximal plural attributive modifies singular conjunct head                                                             ', N'D', N'JANAR', N'P', N'S', NULL, 13, 1, 0);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'B', N'other singular attributive on plural head                                                                               ', N'D', N'JANAR', N'S', N'P', NULL, 12, 3, 1);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'2', N'conjunct subject of this plural verb is singular                                                                        ', N'D', N'SUBJ ', N'S', N'P', N'SELECT a.numbexcep,b.numbexcep,a.* from gnt a,gnt b WHERE a.lxclass=''V'' AND a.numb=''P'' AND a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.numb=''S'' AND b.kaigrp>0 INTO CURSOR temp1
INDEX ON gntnum TAG id
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE numbexcep WITH ''2'' FOR temp1.gntnum>0
', 2, 82, 30);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'E', N'report=SUBJE or lemma=''EKASTOS'' a singular subject on a plural verb                                                     ', N'D', N'SUBJ ', N'S', N'P', NULL, 4, 15, 5);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'o', N'natural plural circumstantial participle sibling of singular OCLOS/PLJQOS                                               ', N'S', N'CIR  ', N'S', N'P', N'Number exception code=o goes on the circumstantial participle, not on the subject.
', 16, 1, 0);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'd', N'deliberate and meaningful singular OC via octhanptr to plural DO                                                        ', N'T', N'OCS  ', N'S', N'P', NULL, 7, 11, 4);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'e', N'plural nominative pendent is resumed by the singular each EKASTOS                                                       ', N'D', N'BSUBS', N'S', N'P', NULL, 17, 2, 1);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'n', N'plural neuter circumstantial participle with singular verb                                                              ', N'D', N'CIR  ', N'P', N'S', NULL, 15, 3, 1);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'D', N'distal singular subject of plural verb                                                                                  ', N'd', N'SUBJ ', N'S', N'P', N'The reason for the number discord is that distal dependents are elliptical and the reader/hearer supplies the accord which is not explicit', 6, 2, 1);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'F', N'plural article on fixed case sinular adjective head used as adverb                                                      ', N'D', N'A    ', N'P', N'S', NULL, 10, 2, 1);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'P', N'neuter plural predicate (adjective or participle) dependent of sgl linkverb                                             ', N'D', N'PCJE ', N'P', N'S', NULL, 9, 22, 8);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'j', N'distal plural attributive of singular conjunct                                                                          ', N'd', N'JPPOS', N'S', N'P', NULL, 11, 1, 0);

INSERT INTO [numbexcep] ([NUMBEXCEP], [DESCRIP], [HEADTYP], [GREL], [NUMB], [NUMBH], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'p', N'plural OCJ to singular DO OCLOS or O MEN (some)                                                                         ', N'T', N'OCJ  ', N'P', N'S', NULL, 8, 4, 1);

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'P ', N'P', N' ', N'prime parent                                                                    ', N'P', 155, 1, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'PA', N'P', N'A', N'prime parent and parent alias                                                   ', N'P', 42, 2, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'PB', N'P', N'B', N'prime parent and parent and child alias                                         ', N'a', 1, 3, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'Pa', N'P', N'a', N'prime parent and child alias                                                    ', N'a', 12, 4, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'S ', N'S', N' ', N'secondary parent                                                                ', N'P', 42, 5, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'SA', N'S', N'A', N'secondary parent and parent alias                                               ', N'P', 2, 6, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'T ', N'T', N' ', N'subset (conditional) parent (secondary)                                         ', N'T', 1, 7, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'TA', N'T', N'A', N'subset (conditional) parent (secondary) and parent alias                        ', N'T', 1, 8, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'Q ', N'Q', N' ', N'unkeyed valid value source from different table                                 ', N'Q', 31, 10, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'Qa', N'Q', N'a', N'unkeyed valid value source and child alias                                      ', N'a', 29, 11, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'U ', N'U', N' ', N'unique key 1-table, not child or parent                                         ', N'U', 193, 12, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'UA', N'U', N'A', N'unique 1-table and parent alias, no same name child                             ', N'A', 1, 13, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'Ua', N'U', N'a', N'unique 1-table and child alias, no same name parent                             ', N'a', 10, 14, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'O ', N'O', N' ', N'non-unique column in 1-table, not child or parent                               ', N'O', 255, 15, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'Oa', N'O', N'a', N'non-unique 1-table and child alias                                              ', N'a', 104, 16, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'N ', N'N', N' ', N'code value=1st letter of column name                                            ', N'L', 63, 17, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'L ', N'L', N' ', N'logical code                                                                    ', N'L', 48, 18, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'R ', N'R', N' ', N'reusable column in more than one table, no valid value source                   ', N'R', 705, 19, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'Ra', N'R', N'a', N'reusable and child alias, not parent, alias child                               ', N'a', 20, 20, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'C ', N'C', N' ', N'child of code table codes                                                       ', N'C', 354, 21, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'p ', N'p', N' ', N'child of prime parent                                                           ', N'p', 625, 22, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'pa', N'p', N'a', N'child of prime parent and child alias (2 parents)                               ', N'p', 21, 23, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N's ', N's', N' ', N'child of secondary parent                                                       ', N'p', 104, 24, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N't ', N't', N' ', N'child of subset (condiitonal) parent                                            ', N't', 5, 25, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'q ', N'q', N' ', N'child of unkeyed (not UK) valid value source                                    ', N'q', 48, 27, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'qa', N'q', N'a', N'child of unkeyed valid value source and child alias                             ', N'a', 61, 28, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'Ta', N'T', N'a', N'subset (conditional) parent and child alias                                     ', N'a', 3, 9, N'b'\x00'');

INSERT INTO [vvacoltype] ([VVACOLTYPE], [VVTYPE], [ACOLTYPE], [DESCR], [FKTYP], [CNT], [ROWORD], [_NullFlags]) VALUES (N'ta', N't', N'a', N'child of subset (parent) parent and child alias (2 parents)                     ', N't', 10, 26, N'b'\x00'');

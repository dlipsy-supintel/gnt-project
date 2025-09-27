INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'1', N'D', N'the readable column is a UK row label itself                                                                            ', 1, 100, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'1', N'2', N'the somewhat readable column is a UK and has infile rlabel decode column like vvrlabltyp=d                              ', 2, 15, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'1', N'd', N'the column is a UK with a separate readable decode row label UK colnam like DESCR in its filnam                         ', 3, 196, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'1', N'p', N'the UK has a parent with a unique row label decode that thus serves as the child row label too                          ', 4, 4, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'1', N'E', N'the column is a UK row "label" easily distinuished but not English                                                      ', 5, 1, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'1', N'o', N'reusable UK ROWORD/3/7 or DESCR                                                                                         ', 6, 6, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'2', N'M', N'this UK has m-col dual UK and all the UK components have labells. SQL in colnam.rlablsql                                ', 7, 63, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'2', N'm', N'this UK has an internal multicol readable label decode specified in uk.uknum                                            ', 8, 31, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'2', N'c', N'this UK has a multicol UK in uknum and each col has decode vvrlabltyp=d/C                                               ', 9, 8, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'2', N'G', N'this UK is an alias of gntnum, which has a multicol label incluing the word and address.                                ', 10, 11, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'2', N'V', N'virtual label (all lables are readable but a few are non-unique and need a code to differentiate                        ', 11, 2, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'3', N'l', N'code list. althouh there is no row label, it is a list of one code.colnam, each with decode                             ', 12, 3, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'4', N'a', N'this non UK column has no label decode but has a parent alias with a label decode                                       ', 13, 121, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'4', N'C', N'child FK of codes.dbf                                                                                                   ', 14, 251, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'4', N'O', N'1-table (non-UK) self interpreting                                                                                      ', 15, 235, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'4', N'Q', N'valid value nonunique parent key, self interpreting                                                                     ', 16, 43, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'4', N'n', N'this numeric column lacks UK label decode.its meaning in row is obvious. so can be PART of mcol labl                    ', 17, 17, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'4', N'L', N'logical                                                                                                                 ', 18, 47, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'4', N'N', N'code value=1st letter of column name                                                                                    ', 19, 42, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'5', N'R', N'reusable,                                                                                                               ', 20, 29, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'6', N'A', N'no label. row label is a possibly very long series of children define ANCLIN                                            ', 21, 2, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'6', N'I', N'no row label except possibly the content of a memofield                                                                 ', 22, 2, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'6', N'X', N'no row label                                                                                                            ', 23, 5, 0);

INSERT INTO [vvrlabltyp] ([VVRLABLTP1], [VVRLABLTYP], [DESCRIP], [ROWORD], [CNT], [PCT]) VALUES (N'6', N'B', N'this colnam has colnam.obsolesc=.t. and will not get a label                                                            ', 24, 22, 0);

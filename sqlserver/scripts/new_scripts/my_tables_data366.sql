INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (1, 1, N'SELECT 000 as cnstp,egntnum as gntnum,recno() as cnstgrp FROM temp1  INTO dbf tempdbf1a', N'EI of EI DE MJ GE Otherwise to conjunct                                         ', NULL, N'P', N' ', N'X', NULL, NULL, NULL, 14);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (1, 2, N'SELECT 000 as cnstp, mgntnum as gntnum,recno() as cnstgrp FROM temp1  INTO dbf tempdbf1a', N'MJ of EI DE MJ GE Otherwise to conjunct                                         ', True, N'N', N'M', N'X', True, True, NULL, 14);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (2, 3, N'SELECT 000 as cnstp,kaigrp as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'leading OUK of OUK OUDENA EI MJ except                                          ', True, N'N', N'1', N'X', True, NULL, NULL, 4);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (2, 4, N'SELECT 000 as cnstp,kaigrp as cnstgrp, ngntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'confirming OUDNA of OUK OUDENA EI MJ except                                     ', True, N'N', N'F', N'k', NULL, NULL, NULL, 4);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (2, 5, N'SELECT 000 as cnstp,kaigrp as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of OUK OUDENA EI MJ except                                                   ', NULL, N'P', N' ', N'X', NULL, NULL, NULL, 4);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (2, 6, N'SELECT 000 as cnstp,kaigrp as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUK OUDENA EI MJ except                                                   ', True, N'N', N'M', N'K', NULL, True, NULL, 4);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (4, 11, N'SELECT 000 as cnstp,kaigrp as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUDEIS of OUDEIS EI/EAN MJ except                                               ', True, N'N', N'1', N'X', True, NULL, NULL, 6);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (4, 12, N'SELECT 000 as cnstp,kaigrp as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of OUDEIS EI/EAN MJ except                                                   ', NULL, N'P', N' ', N'X', NULL, NULL, NULL, 6);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (4, 13, N'SELECT 000 as cnstp,kaigrp as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUDEIS EI/EAN MJ except                                                   ', True, N'N', N'M', N'K', NULL, True, NULL, 6);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (6, 17, N'SELECT 000 as cnstp,kaigrp as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of OUK EI/EAN MJ except (all reversed)                                      ', True, N'N', N'1', N'X', True, NULL, NULL, 2);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (6, 18, N'SELECT 000 as cnstp,kaigrp as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI/EAN of OUK EI/EAN MJ except (all reversed                                    ', False, N'P', N' ', N'X', NULL, NULL, NULL, 2);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (6, 19, N'SELECT 000 as cnstp,kaigrp as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUK EI/EAN MJ except (all reversed)                                       ', True, N'N', N'M', N'K', NULL, True, NULL, 2);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (10, 29, N'SELECT 000 as cnstp,kaigrp as cnstgrp, gntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'first MJ of INA MJ EI MJ OU                                                     ', NULL, N'N', N'M', N'N', True, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (10, 30, N'SELECT 000 as cnstp,kaigrp as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of INA MJ EI MJ OU                                                           ', NULL, N'P', N' ', N'N', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (10, 31, N'SELECT 000 as cnstp,kaigrp as cnstgrp,  mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'second MJ of INA MJ EI MJ OU                                                    ', True, N'N', N'M', N'K', NULL, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (11, 33, N'SELECT 000 as cnstp, recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of EI OUK contrary to fact                                                   ', NULL, N'P', N' ', N'N', NULL, NULL, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (11, 34, N'SELECT 000 as cnstp, recno() as cnstgrp, gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of EI OUK contrary to fact                                                  ', True, N'N', N'1', N'N', True, True, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (12, 35, N'SELECT 000 as cnstp, 1 as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of EI MJN negative oath (with indicative)                                    ', NULL, N'P', N' ', N'X', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (12, 36, N'SELECT 000 as cnstp, 1 as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJN of EI MJN negative oath (with indicative)                                   ', True, N'N', N'M', N'X', True, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (14, 39, N'SELECT 000 as cnstp, recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of EI MJ unless                                                              ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 17);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (14, 40, N'SELECT 000 as cnstp, recno() as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of EI MJ unless                                                              ', True, N'N', N'M', N'N', True, True, NULL, 17);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (8, 23, N'SELECT 000 as cnstp,recno() as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of OUK EI/EAN MJ unless  (all revneg)                                       ', True, N'N', N'1', N'X', True, NULL, NULL, 35);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (8, 24, N'SELECT 000 as cnstp,recno() as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI/EAN of OUK EI/EAN MJ unless (all revneg)                                     ', False, N'P', N' ', N'X', NULL, NULL, NULL, 35);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (8, 25, N'SELECT 000 as cnstp,recno() as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUK EI/EAN MJ unless (all revneg)                                         ', True, N'N', N'M', N'X', NULL, True, NULL, 35);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (15, 41, N'SELECT 000 as cnstp,kaigrp as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of (TIS) EI MJ except with indicative matrix verb                            ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 7);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (15, 42, N'SELECT 000 as cnstp, kaigrp as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of (TIS) EI MJ except with indicative matrix verb                            ', True, N'N', N'M', N'K', True, True, NULL, 7);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (3, 7, N'SELECT 000 as cnstp,recno() as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'leading OUK of OUK OUDENA EI MJ unless                                          ', True, N'N', N'1', N'X', True, NULL, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (3, 8, N'SELECT 000 as cnstp,recno() as cnstgrp, ngntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'confirming OUDNA of OUK OUDENA EI MJ unless                                     ', True, N'N', N'F', N'X', NULL, NULL, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (3, 10, N'SELECT 000 as cnstp,recno() as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUK OUDENA EI MJ unless                                                   ', True, N'N', N'M', N'X', NULL, True, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (3, 9, N'SELECT 000 as cnstp,recno() as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of OUK OUDENA EI MJ unless                                                   ', False, N'P', N' ', N'X', NULL, NULL, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (5, 14, N'SELECT 000 as cnstp,recno() as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUDEIS of OUDEIS EI/EAN MJ unless                                               ', True, N'N', N'1', N' ', True, NULL, NULL, 26);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (5, 15, N'SELECT 000 as cnstp,recno() as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of OUDEIS EI/EAN MJ unless                                                   ', False, N'P', N' ', N'X', NULL, NULL, NULL, 26);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (5, 16, N'SELECT 000 as cnstp,recno() as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUDEIS EI/EAN MJ unless                                                   ', True, N'N', N'M', N'X', NULL, True, NULL, 26);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (16, 43, N'SELECT 000 as cnstp,recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of (TIS) EI MJ unless                                                        ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (16, 44, N'SELECT 000 as cnstp, recno() as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of (TIS) EI MJ unless                                                        ', True, N'N', N'M', N'X', True, True, NULL, 3);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (18, 48, N'SELECT 000 as cnstp,recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EAN of EAN MJ OU MJ unless                                                      ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 5);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (18, 49, N'SELECT 000 as cnstp, recno() as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'first MJ of EAN MJ OU MJ unless                                                 ', True, N'N', N'1', N'X', True, True, NULL, 5);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (18, 50, N'SELECT 000 as cnstp, recno() as cnstgrp, gntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OU of EAN MJ OU MJ unless                                                       ', NULL, N'N', N'O', N'X', NULL, NULL, NULL, 5);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (18, 51, N'SELECT 000 as cnstp, recno() as cnstgrp, m2gntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'second MJ of EAN MJ OU MJ unless                                                ', NULL, N'N', N'N', N'X', NULL, NULL, NULL, 5);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (19, 52, N'SELECT 000 as cnstp,recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI/EAN of EI/EAN MJ OU                                                          ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 13);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (19, 53, N'SELECT 000 as cnstp,recno() as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of EI/EAN MJ OU, kind of double negative                                     ', False, N'N', N'1', N'X', True, True, NULL, 13);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (19, 54, N'SELECT 000 as cnstp,recno() as cnstgrp,gntnum FROM temp1  INTO dbf tempdbf1a', N'OU of EI/EAN MJ OU kind of double negative                                      ', False, N'N', N'1', N'X', NULL, NULL, NULL, 13);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (20, 55, N'SELECT 000 as cnstp,kaigrp as cnstgrp, gntnum FROM temp1  INTO dbf tempdbf1a', N'OUDE of OUDE EI MJ except                                                       ', NULL, N'N', N'1', N'X', True, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (20, 56, N'SELECT 000 as cnstp,kaigrp as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of OUDE EI MJ except                                                         ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (20, 57, N'SELECT 000 as cnstp,kaigrp as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUDE EI MJ except                                                         ', True, N'N', N'M', N'K', NULL, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (22, 61, N'SELECT 000 as cnstp,recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of EI OU EAN MJ  unless, contrary to fact                                    ', NULL, N'P', N' ', N' ', NULL, False, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (22, 62, N'SELECT 000 as cnstp,recno() as cnstgrp, gntnum FROM temp1  INTO dbf tempdbf1a', N'OU of EI OU EAN MJ  unless, contrary to fact                                    ', NULL, N'N', N'1', N'X', True, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (22, 63, N'SELECT 000 as cnstp,recno() as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of EI OU EAN MJ  unless, contrary to fact                                    ', True, N'N', N'1', N'X', NULL, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (21, 58, N'SELECT 000 as cnstp,recno(), ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUDE of OUDE EI MJ unless                                                       ', NULL, N'N', N'1', N'X', True, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (21, 59, N'SELECT 000 as cnstp,recno(), egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of OUDE EI MJ unless                                                         ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (21, 60, N'SELECT 000 as cnstp,recno(), mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUDE EI MJ unless                                                         ', True, N'N', N'M', N'X', NULL, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (17, 45, N'SELECT kaigrp as cnstp,recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of (TIS) EI MJ OU except                                                     ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 2);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (17, 46, N'SELECT kaigrp as cnstp,recno() as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of (TIS) EI MJ OU except, kind of double negative                            ', False, N'N', N'M', N'X', True, True, NULL, 2);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (17, 47, N'SELECT kaigrp as cnstp,recno() as cnstgrp,ngntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OU of (TIS) EI MJ OU except (kind of double negative)                           ', False, N'N', N'1', N'X', NULL, False, NULL, 2);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (10, 32, N'SELECT 000 as cnstp,kaigrp as cnstgrp,  n2gntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OU of INA  MJ EI MJ OU                                                          ', NULL, N'N', N'1', N'N', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (23, 64, N'SELECT 000 as cnstp,recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of EI/EAN separate MJ/OU/OUDEN to verb                                       ', NULL, N'P', N' ', N' ', NULL, False, NULL, 30);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (23, 65, N'SELECT 000 as cnstp,recno() as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OU of EI/EAN separate MJ/OU/OUDEN to verb                                       ', True, N'N', N'1', N'X', True, True, NULL, 30);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (24, 66, N'SELECT 000 as cnstp,kaigrp as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of EI separate MJ to verb conjunct                                           ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (24, 67, N'SELECT 000 as cnstp,kaigrp as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OU of EI separate MJ to verb conjunct                                           ', True, N'N', N'1', N'K', True, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (25, 69, N'SELECT 000 as cnstp,recno() as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of EAN DE MJ/EI DE OUK                                                       ', True, N'N', N'1', N'X', True, True, NULL, 13);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (25, 68, N'SELECT 000 as cnstp,recno() as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EAN of EAN DE MJ/EI DE OUK                                                      ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 13);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (33, 108, N'SELECT 000 as cnstp,kaigrp as cnstgrp, n1gntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJDEN of MJDEN MJDENI ALLA                                                      ', NULL, N'N', N'1', N'K', True, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (33, 109, N'SELECT 000 as cnstp,kaigrp as cnstgrp, n2gntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJDENI of MJDEN MJDENI ALLA                                                     ', NULL, N'N', N'1', N'K', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (33, 110, N'SELECT 000 as cnstp,kaigrp as cnstgrp, agntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'ALLA of MJDEN MJDENI ALLA                                                       ', False, N'P', N' ', N'K', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (26, 70, N'SELECT 000 as cnstp,kaigrp as cnstgrp, ngntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of OU MONON ALLA neg head finite                                            ', True, N'N', N'1', N'X', True, NULL, NULL, 6);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (26, 71, N'SELECT 000 as cnstp,kaigrp as cnstgrp, agntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'ALLA of OU MONON ALLA neg head finite                                           ', NULL, N'P', N' ', N'K', NULL, NULL, NULL, 6);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (27, 72, N'SELECT 000 as cnstp,kaigrp as cnstgrp, ngntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of OU MONON ALLA neg head not finite                                        ', True, N'N', N'O', N'K', True, NULL, NULL, 22);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (27, 73, N'SELECT 000 as cnstp,kaigrp as cnstgrp, agntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'ALLA of OU MONON ALLA neg head not finite                                       ', NULL, N'P', N' ', N'K', NULL, NULL, NULL, 22);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (7, 20, N'SELECT 000 as cnstp,kaigrp as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of OUK EI/EAN MJ except                                                     ', NULL, N'N', N'1', N'X', True, NULL, NULL, 5);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (7, 21, N'SELECT 000 as cnstp,kaigrp as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI/EAN of OUK EI/EAN MJ except                                                  ', NULL, N' ', N' ', N'X', NULL, NULL, NULL, 5);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (7, 22, N'SELECT 000 as cnstp,kaigrp as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUK EI/EAN MJ except                                                      ', True, N'N', N'M', N'K', NULL, True, NULL, 5);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (9, 26, N'SELECT 000 as cnstp,recno() as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of OUK EI/EAN MJ unless                                                     ', False, N'N', N'1', N'X', True, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (9, 27, N'SELECT 000 as cnstp,recno() as cnstgrp, egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI/EAN of OUK EI/EAN MJ unless                                                  ', False, N'P', N' ', N'X', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (9, 28, N'SELECT 000 as cnstp,recno() as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of OUK EI/EAN MJ unless                                                      ', True, N'N', N'M', N'X', NULL, True, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (28, 74, N'SELECT 000 as cnstp,recno() as cnstgrp, ngntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUK of OUK ALL INA                                                              ', True, N'N', N'1', N' ', True, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (28, 75, N'SELECT 000 as cnstp,recno() as cnstgrp, agntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'ALL of  OUK ALL INA                                                             ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (34, 111, N'SELECT 000 as cnstp,recno() as cnstgrp, mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of MJ OUDE of fear                                                           ', NULL, N'N', N'M', N' ', True, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (34, 112, N'SELECT 000 as cnstp,recno() as cnstgrp, ogntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'OUDE of MJ  OUDE of fear                                                        ', NULL, N'N', N'1', N' ', NULL, NULL, NULL, 1);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (13, 37, N'SELECT 000 as cnstp, 1 as cnstgrp,egntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'EI of EI MJ nevertheless modifies main clause                                   ', NULL, N'P', N' ', N' ', NULL, NULL, NULL, NULL);

INSERT INTO [cnstnp] ([CNSTN], [CNSTNP], [CNSTNPSQL], [DESCR], [REVNEG], [NEGALLSOM], [NEGMODET], [CNSTKAI], [CNSTNLEADP], [EINEG], [COMMENT], [CNT]) VALUES (13, 38, N'SELECT 000 as cnstp, 1 as cnstgrp,mgntnum as gntnum FROM temp1  INTO dbf tempdbf1a', N'MJ of EI MJ nevertheless modifies main clause                                   ', True, N'N', N'1', N' ', True, True, NULL, NULL);

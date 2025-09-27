INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'ADJTYP                        ', 1, 1, N'ADJTYP                        ', N'ADJTYP                        ', N'FK ', N'ADJTYP                        ', N'ADJTYP                        ', N'PK ', 9, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'ARTIC                         ', 1, 1, N'ARTIC                         ', N'ARTIC                         ', N'FK ', N'ARTIC                         ', N'ARTIC                         ', N'PK ', 5, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REFCMPL                       ', N'BK                            ', 1, 1, N'                              ', N'                              ', N'FK ', N'BOOKS                         ', N'BK                            ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CHAP                          ', N'BK                            ', 1, 1, N'                              ', N'                              ', N'FK ', N'BOOKS                         ', N'BK                            ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'PERIOD                        ', N'BK                            ', 1, 1, N'                              ', N'                              ', N'FK ', N'BOOKS                         ', N'BK                            ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DRSEN                         ', N'CHAP                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'CHAP                          ', N'CHAP                          ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'VERSE                         ', N'CHAP                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'CHAP                          ', N'CHAP                          ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UNIT                          ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'CLASS                         ', N'CLASS                         ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'MOOD                          ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'CLASS                         ', N'CLASS                         ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'RD ', N'CLASS                         ', N'CLASS                         ', N'PK ', 4, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CLASS                         ', N'FCLASS                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'CLASS                         ', N'CLASS                         ', N'PK ', 3, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CLASS                         ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'PK ', N'CLASS                         ', N'FCLASS                        ', N'FK ', 3, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'CNSTNUM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'CNSTMAST                      ', N'CNSTNUM                       ', N'PK ', 10, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORTCNSTNUM                 ', N'CNSTNUM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'CNSTMAST                      ', N'CNSTNUM                       ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CNSTRULE                      ', N'CNSTNUM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'CNSTMAST                      ', N'CNSTNUM                       ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CNSTNUM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'CNSTMAST                      ', N'CNSTNUM                       ', N'PK ', 59, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CNSTPMAST                     ', N'CNSTNUM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'CNSTMAST                      ', N'CNSTNUM                       ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CNSTRULE                      ', N'CNSTNUM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'CNSTPMAST                     ', N'CNSTNUM                       ', N'FK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CNSTNUM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'CNSTPMAST                     ', N'CNSTNUM                       ', N'FK ', 10, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CNSTRULE                      ', N'CNSTPART                      ', 1, 1, N'                              ', N'                              ', N'FK2', N'CNSTPMAST                     ', N'CNSTPART                      ', N'PK2', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CNSTPART                      ', 1, 1, N'                              ', N'                              ', N'FK2', N'CNSTPMAST                     ', N'CNSTPART                      ', N'PK2', 10, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UK                            ', N'COLNAM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'FCOLNAM                       ', N'COLNAM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'NONNORM                       ', N'COLNAM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'FCOLNAM                       ', N'COLNAM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FKEY                          ', N'CFILNAM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'FCOLNAM                       ', N'FILNAM                        ', N'FK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'NONNORM                       ', N'FILNAM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'FCOLNAM                       ', N'FILNAM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UK                            ', N'FILNAM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'FCOLNAM                       ', N'FILNAM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'DECL                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'DECL                          ', N'DECL                          ', N'PK ', 32, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMDECL                       ', N'DECL                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'DECL                          ', N'DECL                          ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DNROLEDEF                     ', N'DNFUNC                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'DNFUNC                        ', N'DNFUNC                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'DNFUNC                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'DNFUNC                        ', N'DNFUNC                        ', N'PK ', 12, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'ELJUST                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'ELJUST                        ', N'ELJUST                        ', N'PK ', 51, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CLASS                         ', N'FCLASS                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'FCLASS                        ', N'FCLASS                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FILNAM                        ', N'FILAREANUM                    ', 1, 1, N'                              ', N'                              ', N'FK ', N'FILAREA                       ', N'FILAREANUM                    ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FKEY                          ', N'PFILNAM                       ', 1, 1, N'                              ', N'                              ', N'FK3', N'FILNAM                        ', N'FILNAM                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UK                            ', N'FILNAM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'FILNAM                        ', N'FILNAM                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FCOLNAM                       ', N'FILNAM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'FILNAM                        ', N'FILNAM                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FKEY                          ', N'CFILNAM                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'FILNAM                        ', N'FILNAM                        ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FKEYERR                       ', N'CFILNAM                       ', 1, 1, N'                              ', N'                              ', N'   ', N'FKEY                          ', N'CFILNAM                       ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'DNCLASS                       ', 1, 1, N'                              ', N'                              ', N'RD2', N'GCVERS5                       ', N'CLASS                         ', N'RD ', 42, 5, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'EXAPPROVED                    ', N'RECNUM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'GCVERS5                       ', N'RECNUM                        ', N'FK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'STRUCSTATS                    ', N'RECNUM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'GCVERS5                       ', N'RECNUM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'HIERPAIR                      ', N'SUBRECNUM                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'GCVERS5                       ', N'RECNUM                        ', N'FK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'HIERPAIR                      ', N'RECNUM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'GCVERS5                       ', N'RECNUM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'GRAMCLAS1                     ', 1, 1, N'                              ', N'                              ', N'FK3', N'GRAMCLAS                      ', N'GRAMCLAS                      ', N'PK ', 49, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FCLASS                        ', N'GRAMCLAS                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'GRAMCLAS                      ', N'GRAMCLAS                      ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'JUST                          ', N'JUSTTYP                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'JUSTTYP                       ', N'JUSTTYP                       ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'JUSTTYP                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'JUSTTYP                       ', N'JUSTTYP                       ', N'PK ', 8, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'DECL                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMDECL                       ', N'DECL                          ', N'FK ', 33, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMDECL                       ', N'LEXDIF                        ', N'FK ', 33, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PARSHDWD                      ', 1, 1, N'                              ', N'                              ', N'FK2', N'LEMDECL                       ', N'PARSHDWD                      ', N'PK2', 33, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'NEGREPLEM                     ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CNSTPMAST                     ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REFNAM                        ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'VERBTYP                       ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEXEMEV                       ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'INFCTRL                       ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMREPORT                     ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEXEME                        ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GRAMCORD_CHANGE               ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMPROFIL                     ', N'LEMPROFIL                     ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMREPORT                     ', N'LEXDIF                        ', N'FK ', 35, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMREPORT                     ', N'LEXDIF                        ', N'FK ', 36, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMREPORT                     ', N'REPORT                        ', N'   ', 36, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMREPORT                     ', N'REPORT                        ', N'   ', 35, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CLCLASS8                      ', N'LEXCLASS                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXCLASS                      ', N'LEXCLASS                      ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'THRAXCLASS                    ', N'LEXCLASS                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXCLASS                      ', N'LEXCLASS                      ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'PARSHDWD                      ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEXEME                        ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 4, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMREPORT                     ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 4, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEXEMEV                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMDECL                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'SLEXEME                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'INFLECTION                    ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 61, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'ENCLITICS                     ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXDIF                        ', N'LEXDIF                        ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'RD ', N'LEXEME                        ', N'FCLASS                        ', N'   ', 37, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'FCLASS                        ', 1, 1, N'                              ', N'                              ', N'RD ', N'LEXEME                        ', N'FCLASS                        ', N'   ', 30, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMREPORT                     ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXEME                        ', N'LEMPROFIL                     ', N'FK ', 1, 3, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'PARSHDWD                      ', N'LEMPROFIL                     ', 1, 1, N'                              ', N'                              ', N'FK2', N'LEXEME                        ', N'LEMPROFIL                     ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMREPORT                     ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXEME                        ', N'LEXDIF                        ', N'FK ', 1, 3, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXEME                        ', N'LEXDIF                        ', N'FK ', 30, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXEME                        ', N'LEXDIF                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'PARSHDWD                      ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXEME                        ', N'LEXDIF                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEXEME                        ', N'LEXDIF                        ', N'FK ', 37, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PRONADJ                       ', 1, 1, N'                              ', N'                              ', N'RD ', N'LEXEME                        ', N'PRONADJ                       ', N'VL ', 30, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PRONTYP                       ', 1, 1, N'                              ', N'                              ', N'RD ', N'LEXEME                        ', N'PRONTYP                       ', N'VL ', 30, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'MODOBJ                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'MODOBJ                        ', N'MODOBJ                        ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'RD ', N'MOOD                          ', N'CLASS                         ', N'FK ', 38, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'MOOD                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'MOOD                          ', N'MOOD                          ', N'PK ', 38, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'MOOD                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'MOOD                          ', N'MOOD                          ', N'PK ', 47, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEMPROFIL                     ', 1, 1, N'LEXEME                        ', N'LEMPROFIL                     ', N'RD ', N'PARSHDWD                      ', N'LEMPROFIL                     ', N'FK2', 63, 2, N'Deducing the lemma (lemma) from the text starts with the word (the inflection)

SELECT iword,iprofil,count(*) FROM inflection GROUP BY iword,iprofil
17602
SELECT word,count(*) FROM inflection GROUP BY word HAVING count(distinct parshdwd)=1
17551
About 99% of the parsing headwords can be determined uniquely from the inflection (not necessarily theoretically in an absolute sense, but practically and statistically)

SELECT b.iword,b.iprofil,count(*) FROM inflection b,parshdwd a WHERE a.parshdwd=b.parshdwd AND a.lexdif=b.lexdif GROUP BY b.iword,b.iprofil HAVING count(distinct a.lemma+a.lexdif)=1
17540

17540/17551=99.8%


62 words
SELECT b.iword,b.iprofil,count(*),min(a.lemma+a.lexdif),max(a.lemma+a.lexdif) FROM inflection b,parshdwd a WHERE a.parshdwd=b.parshdwd AND a.lexdif=b.lexdif GROUP BY b.iword,b.iprofil HAVING count(distinct a.lemma+a.lexdif)>1

*SELECT count(*) FROM gcvers5 WHERE word in (SELECT b.word FROM inflection b,parshdwd a WHERE a.parshdwd=b.parshdwd AND a.lexdif=b.lexdif GROUP BY b.word HAVING count(distinct a.lemma+a.lexdif)>1)


SELECT count(*) FROM gcvers5 WHERE class>'' '' AND ellips='' '' AND trecnum=0
138168

SELECT count(*) FROM gcvers5 WHERE NOT lemma=''CRISTOS'' AND word<>''ALLA '' AND NOT word=''EIS '' AND NOT word=''JN '' AND NOT word=''EN '' AND NOT word=''EX '' AND NOT word=''EKTOS '' AND NOT lemma=''TIS '' AND NOT (lemma=''AUTOS '' AND NOT word=''AUTOU'') AND word in (SELECT b.word FROM inflection b,parshdwd a WHERE a.parshdwd=b.parshdwd AND a.lexdif=b.lexdif GROUP BY b.word HAVING count(distinct a.lemma+a.lexdif)>1)
     11357
SELECT b.iword,b.iprofil,l.upper,count(*),min(a.lemma+a.lexdif),max(a.lemma+a.lexdif) FROM inflection b,parshdwd a,lexeme l WHERE a.parshdwd=b.parshdwd AND a.lexdif=b.lexdif AND a.lemma=l.lemma AND a.lexdif=l.lexdif GROUP BY b.iword,b.iprofil,l.upper HAVING count(distinct a.lemma+a.lexdif)>1
52 distinct iword

Nouns like IOUDAIA, PISIDIA, PLATEIA and IERON are just substantivized adjectives.

SELECT count(*),ROUND(count(*)/    1388.58,0) as pct FROM gcvers5 WHERE iword+iprofil in (sele iword+iprofil FROM temp1)

Unfortunatelly that 0.5% of the inflections (minus the accent distinctions) account for up to 4% of the occurrances

     wait window 11357/1381.68.
 
 
 *********
The foreign key trace of the redundant lemma theoretically goes from gcvers5 (occurrance) to inflection to parshdwd (declension lexical subword) to lexeme to lemma. However, the lexeme is not separated from the lexdif (so lemma and lexeme are not really separate), so lemma.dbf is not included. And the inflection is merely an intermediate grouping with no characteristics, so inflection is not included in the trace. The occurrance foreign keys bypass inflection and connect directly to parshdwd. Parshdwd contains lemma (which is redundant on gcvers5). In contrast, none of the 4 inflection columns (iword,iprofil,parshdwd,lexdif) are redundant on gcvers5. Since gcvers5  contains lexdif besides the redundant lemma, it connects directly to its grandparent table (lexeme) and its great grandparent table (lemma).

');

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'PARSHDWD                      ', N'LEXDIF                        ', N'FK ', 63, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'INFLECTION                    ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'PARSHDWD                      ', N'LEXDIF                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMDECL                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'PARSHDWD                      ', N'LEXDIF                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'PARSHDWD                      ', N'LEXDIF                        ', N'FK ', 31, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMDECL                       ', N'PARSHDWD                      ', 1, 1, N'                              ', N'                              ', N'PK2', N'PARSHDWD                      ', N'PARSHDWD                      ', N'PK2', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PARSHDWD                      ', 1, 1, N'                              ', N'                              ', N'FK2', N'PARSHDWD                      ', N'PARSHDWD                      ', N'PK2', 31, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PARSHDWD                      ', 1, 1, N'                              ', N'                              ', N'FK2', N'PARSHDWD                      ', N'PARSHDWD                      ', N'PK2', 63, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'INFLECTION                    ', N'PARSHDWD                      ', 1, 1, N'                              ', N'                              ', N'   ', N'PARSHDWD                      ', N'PARSHDWD                      ', N'PK2', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PHRAS2                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'PHRAS2                        ', N'PHRAS2                        ', N'PK ', 8, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'RCASE                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'RCASE                         ', N'RCASE                         ', N'PK ', 4, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REFREL                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REFREL                        ', N'REFREL                        ', N'PK ', 15, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'DNFUNC                        ', 1, 1, N'                              ', N'                              ', N'RD ', N'REPORT                        ', N'DNFUNC                        ', N'FK ', 12, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'TRANSV                        ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORTCC                      ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORTCNSTNUM                 ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT2                       ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 12, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DISCOURSTRACK                 ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMREPORT                     ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'   ', N'REPORT                        ', N'REPORT                        ', N'PK ', 2, 3, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CNSTPMAST                     ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'NEGREPLEM                     ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT                        ', N'REPORT                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'UPFUNC                        ', 1, 1, N'                              ', N'                              ', N'RD ', N'REPORT                        ', N'UPFUNC                        ', N'FK ', 12, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORT2                       ', N'REPORT                        ', N'FK ', 9, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REPORT2                       ', 1, 1, N'                              ', N'                              ', N'FK2', N'REPORT2                       ', N'REPORT2                       ', N'PK2', 9, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'SLEXEME                       ', N'SLEMPROFIL                    ', 1, 1, N'                              ', N'                              ', N'FK ', N'SLEMPROFIL                    ', N'SLEMPROFIL                    ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEXEME                        ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'SLEXEME                       ', N'LEXDIF                        ', N'FK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEXEME                        ', N'SLEMPROFIL                    ', 1, 1, N'                              ', N'                              ', N'   ', N'SLEXEME                       ', N'SLEMPROFIL                    ', N'FK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GRAMSOURC_DEF                 ', N'SOURCE                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'SOURCE                        ', N'SOURCE                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GRAMSOURC_CRITIQ              ', N'SOURCE                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'SOURCE                        ', N'SOURCE                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GRAMSOURC_OVER                ', N'SOURCE                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'SOURCE                        ', N'SOURCE                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'RECNUM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'STRUCSTATS                    ', N'RECNUM                        ', N'FK ', 46, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'EXAPPROVED                    ', N'SQLNUM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'SYNTXSQL                      ', N'SQLNUM                        ', N'   ', 1, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'PPART                         ', N'TENS                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'TENS                          ', N'TENS                          ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'TENS                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'TENS                          ', N'TENS                          ', N'PK ', 40, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CLCLASS9                      ', N'THRAXCLASS                    ', 1, 1, N'                              ', N'                              ', N'FK ', N'THRAXCLASS                    ', N'THRAXCLASS                    ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'ENTKEY                        ', N'COLNAM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'UK                            ', N'COLNAM                        ', N'   ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FKEY                          ', N'PFILNAM                       ', 1, 1, N'                              ', N'                              ', N'FK3', N'UK                            ', N'FILNAM                        ', N'FK ', 4, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UKERR                         ', N'FILNAM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'UK                            ', N'FILNAM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'ENTKEY                        ', N'FILNAM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'UK                            ', N'FILNAM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'UNIT                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'UNIT                          ', N'UNIT                          ', N'PK ', 7, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'UNIT                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'UNIT                          ', N'UNIT                          ', N'PK ', 48, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'REPORT                        ', N'UPFUNC                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'UPFUNC                        ', N'UPFUNC                        ', N'PK ', 11, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UPROLEDEF                     ', N'UPFUNC                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'UPFUNC                        ', N'UPFUNC                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'VERSE                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'VERSE                         ', N'VERSE                         ', N'PK ', 50, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'NOTES                         ', N'VERSE                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'VERSE                         ', N'VERSE                         ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'VOIC                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'VOIC                          ', N'VOIC                          ', N'PK ', 41, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'PPART                         ', N'VOIC                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'VOIC                          ', N'VOIC                          ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REPORT                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'REPORTCC                      ', N'REPORT                        ', N'FK ', 45, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'DNCLASS                       ', 1, 1, N'                              ', N'                              ', N'RD2', N'REPORTCC                      ', N'CLASSH                        ', N'S  ', 45, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'RD ', N'REPORTCC                      ', N'CLASSD                        ', N'S  ', 45, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'EREL                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'EREL                          ', N'EREL                          ', N'PK ', 43, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'ENCLITICS                     ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'INFLECTION                    ', N'LEXDIF                        ', N'FK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEXDIF                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'INFLECTION                    ', N'LEXDIF                        ', N'FK ', 14, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'EXWEED                        ', N'SQLNUM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'EXAPPROVED                    ', N'SQLNUM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'EXWEED                        ', N'RECNUM                        ', 1, 1, N'                              ', N'                              ', N'   ', N'EXAPPROVED                    ', N'RECNUM                        ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'DNCAT                         ', 1, 1, N'                              ', N'                              ', N'RD2', N'GCVERS5                       ', N'CAT                           ', N'RD ', 42, 5, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GRAMCLAS                      ', N'CLCLASS8                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'CLCLASS8                      ', N'CLCLASS8                      ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FCLASS10                      ', N'CLCLASS8                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'CLCLASS8                      ', N'CLCLASS8                      ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CLCLASS9                      ', N'CLCLASS8                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'CLCLASS8                      ', N'CLCLASS8                      ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FCLASS                        ', N'FCLASS10                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'FCLASS10                      ', N'FCLASS10                      ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CLASS                         ', N'CLCLASS9                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'CLCLASS9                      ', N'CLCLASS9                      ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UPFUNC                        ', N'UPFUNC                        ', 1, 1, N'                              ', N'                              ', N'PK ', N'CAT                           ', N'CAT                           ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DNROLEDEF                     ', N'CAT                           ', 1, 1, N'                              ', N'                              ', N'FK ', N'CAT                           ', N'CAT                           ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UPROLEDEF                     ', N'CAT                           ', 1, 1, N'                              ', N'                              ', N'FK ', N'CAT                           ', N'CAT                           ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DNFUNC                        ', N'DNFUNC                        ', 1, 1, N'                              ', N'                              ', N'PK ', N'CAT                           ', N'CAT                           ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FCLASS10                      ', N'CAT                           ', 1, 1, N'                              ', N'                              ', N'FK ', N'CAT                           ', N'CAT                           ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UPROLE                        ', N'UPROLE                        ', 1, 1, N'                              ', N'                              ', N'PK ', N'ROLE                          ', N'ROLE                          ', N'PKO', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DNROLE                        ', N'DNROLE                        ', 1, 1, N'                              ', N'                              ', N'PK ', N'ROLE                          ', N'ROLE                          ', N'PKO', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DNROLEDEF                     ', N'DNROLE                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'DNROLE                        ', N'DNROLE                        ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'UPROLEDEF                     ', N'UPROLE                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'UPROLE                        ', N'UPROLE                        ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CAT                           ', N'FUNCTYP                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'FUNCTYP                       ', N'FUNCTYP                       ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CAT                           ', N'CATTYP                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'CATTYP                        ', N'CATTYP                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'CLASS                         ', 1, 1, N'                              ', N'                              ', N'RD ', N'UNIT                          ', N'CLASS                         ', N'FK ', 7, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FCOLNAM                       ', N'COLNAM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'COLNAM                        ', N'COLNAM                        ', N'PK ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'COLVALC1                      ', N'COLNAM                        ', 1, 1, N'                              ', N'                              ', N'FK ', N'COLNAM                        ', N'COLNAM                        ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'COLNAM                        ', N'COLTYPE                       ', 1, 1, N'                              ', N'                              ', N'FK ', N'COLTYPE                       ', N'COLTYPE                       ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'COLTYPE2                      ', N'COLTYPE                       ', 1, 1, N'                              ', N'                              ', N'   ', N'COLTYPE                       ', N'COLTYPE                       ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'FCOLNAM                       ', N'COLTYPE2                      ', 1, 1, N'                              ', N'                              ', N'FK ', N'COLTYPE2                      ', N'COLTYPE2                      ', N'PK ', 3, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DRSEN                         ', N'BK                            ', 1, 1, N'                              ', N'                              ', N'RD ', N'PERIOD                        ', N'BK                            ', N'FK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'BK                            ', 1, 1, N'                              ', N'                              ', N'RD ', N'PERIOD                        ', N'BK                            ', N'FK ', 54, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PERIOD                        ', 1, 1, N'                              ', N'                              ', N'RD ', N'PERIOD                        ', N'PERIOD                        ', N'PK2', 54, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DRSEN                         ', N'PERIOD                        ', 1, 1, N'                              ', N'                              ', N'FK2', N'PERIOD                        ', N'PERIOD                        ', N'PK2', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'REFCMPL                       ', 1, 1, N'                              ', N'                              ', N'FK2', N'PERIOD                        ', N'REFCMPL                       ', N'PK2', 54, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'SECT                          ', 1, 1, N'                              ', N'                              ', N'RD ', N'DIV                           ', N'SECT                          ', N'FK ', 55, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'DIV                           ', 1, 1, N'                              ', N'                              ', N'FK2', N'DIV                           ', N'DIV                           ', N'PK2', 55, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'ISN                           ', N'DRSEN                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'DRSEN                         ', N'DRSEN                         ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'CHAPDRSEN                     ', N'DRSEN                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'DRSEN                         ', N'DRSEN                         ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'SECT                          ', N'ISN                           ', 1, 1, N'                              ', N'                              ', N'FK ', N'ISN                           ', N'ISN                           ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'ISN                           ', 1, 1, N'                              ', N'                              ', N'RD ', N'SECT                          ', N'ISN                           ', N'FK ', 56, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'DIV                           ', N'SECT                          ', 1, 1, N'                              ', N'                              ', N'FK ', N'SECT                          ', N'SECT                          ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'SECT                          ', 1, 1, N'                              ', N'                              ', N'RD ', N'SECT                          ', N'SECT                          ', N'PK ', 56, 2, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'LEMPROFIL                     ', N'LEMMA                         ', 1, 1, N'                              ', N'                              ', N'FK ', N'LEMMA                         ', N'LEMMA                         ', N'PK ', 1, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'ENCLITICS                     ', N'PARSHDWD                      ', 1, 1, N'                              ', N'                              ', N'   ', N'INFLECTION                    ', N'PARSHDWD                      ', N'   ', 2, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'PARSHDWD                      ', 1, 1, N'                              ', N'                              ', N'FK2', N'INFLECTION                    ', N'PARSHDWD                      ', N'   ', 14, 1, NULL);

INSERT INTO [fktrace] ([FILNAM], [COLNAM], [TRACENUM], [STEP], [OFILNAM], [OCOLNAM], [COLTYPE2], [PFILNAM], [PCOLNAM], [COLTYPE3], [FKEYNUM], [PUKNUM], [COMMENT]) VALUES (N'GCVERS5                       ', N'LEMPROFIL                     ', 1, 2, N'LEXEME                        ', N'LEMPROFIL                     ', N'RD ', N'LEXEME                        ', N'LEMPROFIL                     ', N'PK2', 1, 1, NULL);

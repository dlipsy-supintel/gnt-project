INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'DUS                 ', N'REPORT              ', 2, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'ELDECLGEND          ', N'LEXEME              ', 1, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'MOOD                ', N'MV2NEG5             ', 2, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'PARSEDINFL          ', N'GNT                 ', 9, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'PARSEDINFL          ', N'MLEXEME             ', 7, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'PARSEDINFL          ', N'PPSUBLEXEME         ', 7, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'PARSEDINFL          ', N'PTCSMPL             ', 9, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'PARSEDINFL          ', N'PTCSUBLEXEME        ', 7, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'PARSEDINFL          ', N'SSMPL               ', 9, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'THREECAT            ', N'NONDEFAULT_IHUS     ', 1, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'THREECAT            ', N'REPORT              ', 1, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'AUGTRUNK            ', N'PARSEDINFL          ', 2, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'AUGTRUNK            ', N'PARSEDINFL          ', 3, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'AUGTRUNK            ', N'PARSEDINFL          ', 5, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'BACKS               ', N'PARSEDINFL          ', 2, NULL);

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'ALIAS               ', N'VVMALIAS            ', 1, N'To the pcfcolnam maintenance routine in validval, vvmalias.dbf appears to be a child of alias.dbf (even though alias has two columns and vvmalias.dbf has only one) because vvmalias iteslf is a child alias of colnam and alias.dbf contains vvmalias and colnam, both aliases of colnam, and therefore both columns of alias appear to exist in vvmalias. And in a convoluted sense vvmalias could be considered a child of alias (even though the real parent child relation is the other way round), but it is meaningless.');

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'GNT                 ', N'GNT                 ', 5, N'This is a redundant key of a self join on gntnum. The two rows will not have a the same redundant key.');

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'REPORT              ', N'REPORT              ', 2, N'This is a redundant UK on a self join. The two rows of will not have the same redundant value.
');

INSERT INTO [xpcfpair] ([PFILNAM], [CFILNAM], [UKNUM], [COMMENT]) VALUES (N'FCOLNAM             ', N'VIEW                ', 1, NULL);

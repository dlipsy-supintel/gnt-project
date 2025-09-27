INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (7, N'unaccented proclitic link                                                       ', N' ', 13121, 9, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (6, N'oxytone proclitic OU=No                                                         ', N'O', 17, NULL, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (8, N'unaccented elided link                                                          ', N'n', 1363, 1, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (9, N'elided perispomenon TOUT link                                                   ', N'n', 17, NULL, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (10, N'properispomenon or proparoxytone nonclitic with second accent link with enclitic', N'n', 1099, 1, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (11, N'oxytone nonclitic                                                               ', N'o', 40025, 29, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (13, N'unaccented Hebrew break                                                         ', N'n', 17, NULL, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (12, N'nonoxytone nonclitic                                                            ', N'n', 78246, 57, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (1, N'unenclitic type metaclitic                                                      ', N'I', 386, NULL, N'An unenclitic type contextual accent rule is one where the metaclitic inflection is always unenclitic if it is ESTIN or SOU,
	and accented for the other GNT members of one of those 7 carap.accrul2 in  accsect=1.

SELECT a.accsect,lemma,COUNT(*),e.iacctyp,i.descr,ass.descr,MIN(e.ntword),MAX(e.ntword) FROM gnt e INNER JOIN  carap c ON c.gntnum=e.gntnum ;
	INNER JOIN accrul2 a ON a.accrul2=c.accrul2 INNER JOIN iacctyp i ON i.iacctyp=e.iacctyp ;
	INNER JOIN accsect ass ON a.accsect=ass.accsect WHERE not e.iacctyp$''N2H'' GROUP BY a.accsect,lemma,e.iacctyp,i.descr,ass.descr INTO CURSOR iacctypEeIPpU
*55
The 10 metaclics, the  8 proclitics and the 15 elided unaccented prepositions and TOUT
');

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (3, N'double enclitic with throwback acute from following unaccented encliticd        ', N'e', 51, NULL, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (4, N'unaccented enclitic                                                             ', N' ', 3422, 2, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (2, N'anapestic: dissyllabic enclitic after paroxytone has ultima accent              ', N' ', 297, NULL, NULL);

INSERT INTO [accsect] ([ACCSECT], [DESCR], [CACCTYPC], [CNT], [PCT], [COMMENT]) VALUES (5, N'oxytone proclitic acute throwback link before enclitic                          ', N' ', 106, NULL, NULL);

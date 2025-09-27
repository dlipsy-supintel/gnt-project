INSERT INTO [fkm] ([CFILNAM], [PFILNAM], [UKNUM], [FKMSQL], [COMMENT], [ERRCNT]) VALUES (N'PARSEDINFL                    ', N'ELDECL_PARS_TERMIN            ', 1, N'sele * from parsedinfl where case>'' '' and termexcep<>''T'' and NOT ELDECL+GEND+NUMB+CASE+SUBDECL+TERMIN IN (SELECT ELDECL+GEND+NUMB+CASE+SUBDECL+TERMIN FROM eldecl_pars_termin) into cursor temp1', N'eldecl_parsed_termin is the lookup master valid value parent table for all combinations of  ELDECL+GEND+NUMB+CASE+SUBDECL+TERMIN in declensional words (case>'' '') in parsedinfl.dbf except for termexcep=T. The UK of eldecl_parsed_termin is ELDECL    GEND      NUMB      CASE. subdecl and termin are attributes of the table.', 0);

INSERT INTO [fkm] ([CFILNAM], [PFILNAM], [UKNUM], [FKMSQL], [COMMENT], [ERRCNT]) VALUES (N'PARSEDINFL                    ', N'AUGTRUNK                      ', 1, N'SELECT * from parsedinfl WHERE class=''V'' AND NOT PPLEMMA+PPART+TRUNK+AUG in (sele PPLEMMA+PPART+TRUNK+AUG FROM augtrunk) into cursor temp1', NULL, NULL);

INSERT INTO [fkm] ([CFILNAM], [PFILNAM], [UKNUM], [FKMSQL], [COMMENT], [ERRCNT]) VALUES (N'PARSEDINFL                    ', N'BACKS                         ', 1, N'SELECT * from parsedinfl WHERE NOT EMPTY(btype) AND NOT btype+backdomain in (sele btype+backdomain FROM backs) into cursor temp1
', NULL, NULL);

INSERT INTO [fkm] ([CFILNAM], [PFILNAM], [UKNUM], [FKMSQL], [COMMENT], [ERRCNT]) VALUES (N'PARSEDINFL                    ', N'PPSMPL                        ', 6, N'SELECT mslemma,ppslemma,* from parsedinfl WHERE cnt>0 AND NOT EMPTY(mslemma) AND NOT EMPTY(ppslemma) AND NOT mslemma+ppslemma in (sele mslemma+ppslemma FROM ppsmpl) into cursor temp1', N'Normally ppsmpl is a parent of parsedinfl on mslemma-ppslemma.
However it must be qualified with cnt>0 because ppsmpl is only an extract from parsedinfl where cnt>0.
', NULL);

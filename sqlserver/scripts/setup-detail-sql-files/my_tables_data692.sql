INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'CASE      ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.CASE<>b.CASE into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'CLASS     ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.CLASS<>b.CLASS into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'GEND      ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.GEND<>b.GEND into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'LEMMA     ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.LEMMA<>b.LEMMA into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'LEXART    ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.LEXART<>b.LEXART into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'LXCLASS   ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.LXCLASS<>b.LXCLASS into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'MOOD      ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.MOOD<>b.MOOD into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'NUMB      ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.NUMB<>b.NUMB into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'PARS7     ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.PARS7<>b.PARS7 into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'PERS      ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.PERS<>b.PERS into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'SSART     ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.SSART<>b.SSART into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'SSLEMMA   ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.SSLEMMA<>b.SSLEMMA into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'TENS      ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.TENS<>b.TENS into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'UK1LEX    ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.UK1LEX<>b.UK1LEX into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'UK1SSMPL  ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.UK1SSMPL<>b.UK1SSMPL into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'UK1TVP    ', 0, N'r', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.UK1TVP<>b.UK1TVP into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARSEDINFL          ', N'UK1PI     ', N'VOIC      ', 0, N'c', 0, N'sele b.class,a.class,a.mword,b.ntword,b.* from gnt b,parsedinfl a where b.ntword=a.mword and b.lemma=a.lemma and b.pars7=a.pars7 and a.cnt>0 and a.VOIC<>b.VOIC into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'ACFPAIR   ', 0, N'r', 0, N'select b.* from gnt b,report a where a.report=b.report and a.ACFPAIR<>b.ACFPAIR into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'ASMTYPPOS ', 0, N'N', 874, N'select b.* from gnt b,report a where a.report=b.report and a.ASMTYPPOS<>b.ASMTYPPOS into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'DFUNC     ', 0, N'r', 0, N'select b.* from gnt b,report a where a.report=b.report and a.DFUNC<>b.DFUNC into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'FPAIR     ', 0, N'r', 0, N'select b.* from gnt b,report a where a.report=b.report and a.FPAIR<>b.FPAIR into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'GREL      ', 0, N'r', 0, N'select b.* from gnt b,report a where a.report=b.report and a.GREL<>b.GREL into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'REPHFUNC  ', 0, N'r', 0, N'select b.* from gnt b,report a where a.report=b.report and a.REPHFUNC<>b.REPHFUNC into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'UK1ASCTYP ', 0, N'N', 2396, N'select b.* from gnt b,report a where a.report=b.report and a.UK1ASCTYP<>b.UK1ASCTYP into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'CLASS     ', N'CLASS               ', N'CLASS     ', N'ATTRSCALE ', 1, N'N', 14217, N'SELECT a.* FROM gnt b,class a WHERE a.class=b.class AND b.attrscale>0 and a.ATTRSCALE<>b.ATTRSCALE into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'LXCLASS   ', N'LXCLASS             ', N'LXCLASS   ', N'LXCAT     ', 0, N'r', 0, N'SELECT a.* FROM gnt b,lxclass a WHERE a.lxclass=b.lxclass and a.LXCAT<>b.LXCAT into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UNIT      ', N'UNIT                ', N'UNIT      ', N'IS        ', 0, N'r', 0, N'SELECT a.* FROM gnt b,unit a WHERE a.unit=b.unit and a.IS<>b.IS into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'SENP      ', N'SENP                ', N'SENP      ', N'BK        ', 0, N'r', 0, N'SELECT a.* FROM gnt b,senp a WHERE a.senp=b.senp and a.BK<>b.BK into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'SENP      ', N'SENP                ', N'SENP      ', N'PERIOD    ', 0, N'r', 0, N'SELECT a.* FROM gnt b,senp a WHERE a.senp=b.senp and a.PERIOD<>b.PERIOD into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'IS        ', N'IS                  ', N'IS        ', N'SENP      ', 0, N'r', 0, N'SELECT a.* FROM gnt b,is a WHERE a.is=b.is and a.SENP<>b.SENP into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'SEQ       ', N'GC2                 ', N'SEQ       ', N'BKCHAPVERS', 0, N'n', 815, N'SELECT * FROM gnt WHERE NOT seq in (SELECT seq FROM gc2) and not EMPTY(BKCHAPVERS) into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'SEQ       ', N'GC2                 ', N'SEQ       ', N'LONGBRAC  ', 0, N'n', 1, N'SELECT * FROM gnt WHERE NOT seq in (SELECT seq FROM gc2) and not EMPTY(LONGBRAC) into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1LEX    ', N'LEXEME              ', N'UK1LEX    ', N'UPPER     ', 0, N'r', 0, N'SELECT a.* FROM gnt b,lexeme a WHERE a.lemma=b.lemma and a.lexart=b.lexart and a.UPPER<>b.UPPER into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1LEX    ', N'LEXEME              ', N'UK1LEX    ', N'NEGMO     ', 0, N'r', 0, N'SELECT a.* FROM gnt b,lexeme a WHERE a.lemma=b.lemma and a.lexart=b.lexart and a.NEGMO<>b.NEGMO into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'SECT      ', N'SECT                ', N'SECT      ', N'UNIT      ', 0, N'r', 0, N'SELECT a.* FROM gnt b,sect a WHERE a.sect=b.sect and a.UNIT<>b.UNIT into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'SECT      ', N'SECT                ', N'SECT      ', N'SECTINIS  ', 0, N'r', 0, N'SELECT a.* FROM gnt b,sect a WHERE a.sect=b.sect and a.SECTINIS<>b.SECTINIS into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REPORT    ', N'REPORT              ', N'REPORT    ', N'REPORT    ', 0, N'b', 71748, NULL);

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'SEMFUNC   ', N'SEMFUNC             ', N'SEMFUNC   ', N'SEMFUNC   ', 0, N'b', 59, NULL);

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'PERIOD    ', N'PERIOD              ', N'PERIOD    ', N'PERIODCMPL', 0, N'r', 0, N'SELECT a.* FROM gnt b,period a WHERE a.period=b.period and a.PERIODCMPL<>b.PERIODCMPL into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'PERIOD    ', N'PERIOD              ', N'PERIOD    ', N'REFCMPL   ', 0, N'r', 0, N'SELECT a.* FROM gnt b,period a WHERE a.period=b.period and a.REFCMPL<>b.REFCMPL into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1LGOVOP ', N'LEMGOV_OPCASE       ', N'UK1LGOVOP ', N'CASEDER   ', 0, N'n', 53505, N'SELECT * FROM gnt WHERE empty( uk1lgovop) and not EMPTY(CASEDER) into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'DUSC      ', N'DUSC                ', N'DUSC      ', N'DUSC      ', 0, N'k', 0, N'SELECT * FROM gnt WHERE dusc<>lxcat+dfunc and not EMPTY(DUSC) into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'HCFUNCSET ', N'HCFUNCSET           ', N'HCFUNCSET ', N'DHCFUNC   ', 0, N'c', 0, N'SELECT b.* FROM gnt b,HCFUNCSET  a WHERE a.HCFUNCSET =b.HCFUNCSET and a.DHCFUNC<>b.DHCFUNC into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'HUSCHCFUNC', N'HCFUNCSET           ', N'HCFUNCSET ', N'NHCFUNC   ', 0, N'c', 0, N'SELECT b.* FROM gnt b,HCFUNCSET  a WHERE a.HCFUNCSET =b.HCFUNCSET and a.NHCFUNC<>b.NHCFUNC into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'HUSC      ', N'HUSC                ', N'HUSC      ', N'HUSC      ', 0, N'k', 0, N'SELECT * FROM gnt WHERE hdptr>0 AND husc<>hlxcat+rephfunc and not EMPTY(HUSC) into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'HCFUNCSET ', N'HCFUNCSET           ', N'HCFUNCSET ', N'HCFUNCSET ', 0, N'k', 0, N'SELECT * FROM gnt WHERE hcfuncset>'' '' AND hcfuncset<>dhcfunc+nhcfunc into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'HCUSC     ', N'HCUSC               ', N'HCUSC     ', N'HCUSC     ', 0, N'k', 0, N'SELECT * FROM gnt WHERE hcusc>'' '' AND hcusc<>lxcat+hcfuncset INTO CURSOR temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'HDPTR     ', N'GNT                 ', N'GNTNUM    ', N'HCLASS    ', 0, N'd', 59, NULL);

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'HDPTR     ', N'GNT                 ', N'GNTNUM    ', N'HLXCAT    ', 0, N'd', 59, NULL);

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'USCPAIR   ', N'USCPAIR             ', N'USCPAIR   ', N'USCPAIR   ', 0, N'k', 0, N'SELECT uscpair,dusc,husc,* FROM gnt WHERE NOT EMPTY(uscpair) AND uscpair<>lxcat+fpair+hlxcat into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1LEX    ', N'LEXEME              ', N'UK1LEX    ', N'UK1PI     ', 0, N'N', 114517, N'SELECT b.* FROM gnt b,lexeme a WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND a.uk1pi<>b.uk1pi into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1LRS    ', N'LEMREPSEM           ', N'UK1LRS    ', N'UK1REPSEM ', 0, N'r', 0, N'SELECT b.* FROM gnt b,lemrepsem a WHERE a.lemma=b.lemma AND a.report=b.report AND a.semfunc=b.semfunc AND a.uk1repsem<>b.uk1repsem into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'LXSTRUCTYP          ', N'LXSTRUCTYP', N'LXACFPAIR ', 0, N'k', 0, N'SELECT * FROM gnt WHERE NOT EMPTY(lxstructyp) AND lxstructyp<>lxcat+acfpair+hcfuncset into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'STRUCTYP  ', N'STRUCTYP            ', N'STRUCTYP  ', N'LXSTRUCTYP', 0, N'r', 0, N'SELECT b.* FROM gnt b,structyp a WHERE a.structyp=b.structyp AND a.lxstructyp<>b.lxstructyp into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'STRUCTYP  ', N'STRUCTYP            ', N'STRUCTYP  ', N'MJSTRUCTYP', 0, N'N', 27726, N'SELECT b.* FROM gnt b,structyp a WHERE a.structyp=b.structyp AND a.mjstructyp<>b.mjstructyp into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'PREDTYP2  ', N'PREDTYP2            ', N'PREDTYP2  ', N'TRUEPASS  ', 0, N'r', 0, N'SELECT b.* FROM gnt b,predtyp2 a WHERE a.predtyp2=b.predtyp2 AND a.truepass<>b.truepass into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REFREL    ', N'REFREL              ', N'REFREL    ', N'SRCCLASS  ', 0, N'r', 0, N'SELECT * FROM gnt b,refrel a WHERE a.refrel=b.refrel AND a.srcclass<>b.srcclass into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'REFREL    ', N'REFREL              ', N'REFREL    ', N'ANACLASS  ', 0, N'r', 0, N'SELECT * FROM gnt b,refrel a WHERE a.refrel=b.refrel AND a.anaclass<>b.anaclass into cursor temp1');

INSERT INTO [redundcol] ([FILNAM], [FK], [PFILNAM], [PUK], [PCOLNAM], [FORK], [INHERTYP2], [ERRCNT], [COMMENT]) VALUES (N'GNT                 ', N'UK1REPSEM ', N'REPSEMFUNC          ', N'UK1REPSEM ', N'INTIMLEV  ', 0, N'N', 28322, N'SELECT b.* FROM gnt b,repsemfunc a WHERE a.uk1repsem=b.uk1repsem AND a.intimlev<>b.intimlev into cursor temp1');

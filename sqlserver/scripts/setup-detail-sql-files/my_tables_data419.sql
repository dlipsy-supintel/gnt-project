INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'DUALFKEY            ', N'UK1DUALUK ', N'FK        ', N'DUALUK              ', N'COLNAM    ', N'FILNAM    COLNAM    UKCOLS                                                                          ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'DUALFKEY            ', N'UK1DUALUK ', N'FILNAM    ', N'DUALUK              ', N'FILNAM    ', N'FILNAM    COLNAM    UKCOLS                                                                          ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY                ', N'UK1UK     ', N'PFILNAM   ', N'UK                  ', N'FILNAM    ', N'FILNAM    UKCOLS    UKWHERE                                                                         ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY                ', N'UK1UK     ', N'PFILNAM   ', N'UK                  ', N'FILNAM    ', N'FILNAM    UKNUM                                                                                     ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'INHERITCOL          ', N'FCOLNUM   ', N'PUK       ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'INHERITCOL          ', N'FCOLNUM   ', N'FILNAM    ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    FK                                                                                        ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM   FORK                                                                            ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'LEXEME              ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'PPMSLEMMA ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'PTCMSLEMMA', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'REPORT              ', N'FPAIR     ', N'GRACHAN   ', N'FPAIR               ', N'DFUNC     ', N'DFUNC     REPHFUNC                                                                                  ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'REPORT              ', N'FPAIR     ', N'SDFUNC    ', N'FPAIR               ', N'DFUNC     ', N'DFUNC     REPHFUNC                                                                                  ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'REPORT              ', N'FPAIR     ', N'SDFUNCNOT ', N'FPAIR               ', N'DFUNC     ', N'DFUNC     REPHFUNC                                                                                  ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'REFNAM              ', N'UK1LEX    ', N'DSRC      ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1CHPP   ', N'DSRC      ', N'CHIEFPP             ', N'LEMMA     ', N'LEMMA     PLEMMA                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1HLRS   ', N'DSRC      ', N'HLEMREPSEM          ', N'LEMMA     ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LEX    ', N'DSRC      ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LGOVOP ', N'DSRC      ', N'LEMGOV_OPCASE       ', N'LEMMA     ', N'LEMMA     LEXART    CASEDER                                                                         ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LRS    ', N'DSRC      ', N'LEMREPSEM           ', N'LEMMA     ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'DSRC      ', N'PARSEDINFL          ', N'LEMMA     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'LEXEME              ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'LEXART    ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'LEXEME              ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'LEXART    ', N'MWORD     PARS7     SSLEMMA   LEXART    LXPREFIX                                                    ', 5, 28);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'HLXCAT    ', N'LXSTRUCTYP          ', N'LXCAT     ', N'LXCAT     ACFPAIR   DHCFUNC   NHCFUNC                                                               ', 4, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'STRUCTYP  ', N'HCLASS    ', N'STRUCTYP            ', N'CLASS     ', N'CLASS     LXSTRUCTYP                                                                                ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'ISUBPOS2  ', N'DIACRIT_XREF        ', N'ISUBPOS   ', N'DIACRIT6  DIAERPOS  ISUBPOS   ISUBPOS2  BREATHER                                                    ', 5, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'ISUBPOS2  ', N'DIACRIT_XREF        ', N'ISUBPOS   ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 9, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', 4, 23);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'PPMLEMMA  ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'PPMLEMMA  ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', 4, 23);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'PCASE     ', N'PARS7               ', N'CASE      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 7, 5);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'SUBSTGEND ', N'PARS7               ', N'GEND      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 7, 5);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'PCASE     ', N'PARS7               ', N'CASE      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 7, 5);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'SUBSTGEND ', N'PARS7               ', N'GEND      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 7, 5);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTMSNUM', N'ROOT1     ', N'SROOTMS             ', N'ROOT      ', N'ROOT      MSLEMMA   MART                                                                            ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTMSNUM', N'ROOT2     ', N'SROOTMS             ', N'ROOT      ', N'ROOT      MSLEMMA   MART                                                                            ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTMSNUM', N'ROOT1     ', N'SROOTMS             ', N'ROOT      ', N'ROOT      SROOTNUM  RMSPSR                                                                          ', 3, 3);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTMSNUM', N'ROOT2     ', N'SROOTMS             ', N'ROOT      ', N'ROOT      SROOTNUM  RMSPSR                                                                          ', 3, 3);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GT', N'PCASE     ', N'SUBDECL3G_TERMIN    ', N'CASE      ', N'SUBDECL3G GEND      NUMB      CASE                                                                  ', 4, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1BAKDECL', N'PCASE     ', N'BACK_SUBDECL3G      ', N'CASE      ', N'SUBDECL3G GEND      NUMB      CASE      BTYPE     BACKEXCEP                                         ', 6, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'PCASE     ', N'SUBDECL_TERMIN      ', N'CASE      ', N'SUBDECL   NUMB      CASE      TERMIN                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'SSLXCLASS ', N'MSMPL               ', N'LXCLASS   ', N'SSLEMMA   MART      LXCLASS   MSTRUNK   MSLXDECL  MSCJUG                                            ', 6, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'MSTRUNK   ', N'AUGTRUNK            ', N'TRUNK     ', N'PPMLEMMA  TRUNK     AUG       MART                                                                  ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PPLA   ', N'DSRC      ', N'PREDPOS_LEM_ADJTYP  ', N'LEMMA     ', N'LEMMA     LEXART    ADJTYP                                                                          ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'INHERITCOL          ', N'FCOLNUM   ', N'FK        ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'LEXART    ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1REPCC  ', N'HCLASS    ', N'REPORTCC            ', N'CLASS     ', N'REPORT    HCLASS    CLASS                                                                           ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'USCPAIR   ', N'HLXCAT    ', N'USCPAIR             ', N'LXCAT     ', N'LXCAT     HLXCAT    FPAIR                                                                           ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'LSTWORD   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'MSTWORD   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'MSTWORD   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', 4, 23);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', 4, 23);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MLEMMA    MART                                                                  ', 4, 23);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MSLEMMA   MART      LXPREFIX                                                    ', 5, 27);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     MSLEMMA   MART      LXPREFIX                                                    ', 5, 27);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'DUSC      ', N'HLXCAT    ', N'DUSC                ', N'LXCAT     ', N'LXCAT     DFUNC                                                                                     ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LEX    ', N'SSART     ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LGOVOP ', N'SSART     ', N'LEMGOV_OPCASE       ', N'LEXART    ', N'LEMMA     LEXART    CASEDER                                                                         ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PPLA   ', N'SSART     ', N'PREDPOS_LEM_ADJTYP  ', N'LEXART    ', N'LEMMA     LEXART    ADJTYP                                                                          ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MEMOS               ', N'FCOLNUM   ', N'UKCOL1    ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'HCUSC     ', N'HLXCAT    ', N'HCUSC               ', N'LXCAT     ', N'LXCAT     DHCFUNC   NHCFUNC                                                                         ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'LXACFPAIR ', N'HLXCAT    ', N'LXACFPAIR           ', N'LXCAT     ', N'LXCAT     ACFPAIR                                                                                   ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1DERIV3 ', N'HCLASS    ', N'REPHFUNCDERIV3      ', N'CLASS     ', N'HCLASS    CLASS     HDFUNC    DFUNC                                                                 ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'PTRUNK    ', N'AUGTRUNK            ', N'TRUNK     ', N'PPMLEMMA  TRUNK     AUG       MART                                                                  ', 4, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1BACKS  ', N'DBTYPE    ', N'BACKS               ', N'BTYPE     ', N'BTYPE     BACKDOMAIN                                                                                ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GRELATION           ', N'FCOLNUM   ', N'WD1COLNAM ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GN', N'SUBSTGEND ', N'SUBDECL3GN          ', N'GEND      ', N'SUBDECL3G GEND                                                                                      ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GT', N'SUBSTGEND ', N'SUBDECL3G_TERMIN    ', N'GEND      ', N'SUBDECL3G GEND      NUMB      CASE                                                                  ', 4, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SUBDECLCG ', N'SUBSTGEND ', N'SUBDECL3G_CLASSGEND ', N'GEND      ', N'SUBDECL3G CLASS     GEND                                                                            ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1BAKDECL', N'SUBSTGEND ', N'BACK_SUBDECL3G      ', N'GEND      ', N'SUBDECL3G GEND      NUMB      CASE      BTYPE     BACK                                              ', 6, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1BAKDECL', N'SUBSTGEND ', N'BACK_SUBDECL3G      ', N'GEND      ', N'SUBDECL3G GEND      NUMB      CASE      BTYPE     BACKEXCEP                                         ', 6, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1BAKDECL', N'DBTYPE    ', N'BACK_SUBDECL3G      ', N'BTYPE     ', N'SUBDECL3G GEND      NUMB      CASE      BTYPE     BACK                                              ', 6, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1BAKDECL', N'DBTYPE    ', N'BACK_SUBDECL3G      ', N'BTYPE     ', N'SUBDECL3G GEND      NUMB      CASE      BTYPE     BACKEXCEP                                         ', 6, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1BTYPDCL', N'DBTYPE    ', N'BTYPESUBDECL3G      ', N'BTYPE     ', N'BTYPE     SUBDECL3G                                                                                 ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1LEX    ', N'SSART     ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1LEXV   ', N'SSART     ', N'LEXEMEV             ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'UK1PTCSMPL', N'DBTYPE    ', N'PTCSMPL             ', N'BTYPE     ', N'PTCMSLEMMABTYPE                                                                                     ', 2, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'USCPAIR             ', N'DUSC      ', N'HLXCAT    ', N'DUSC                ', N'LXCAT     ', N'LXCAT     DFUNC                                                                                     ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'DUALFKEYM           ', N'UK1DUALFK ', N'PFILNAM   ', N'DUALFKEY            ', N'FILNAM    ', N'FILNAM    FK        UKCOLS                                                                          ', 3, 3);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'CLASS     ', N'SSLXCLASS ', N'CLASS               ', N'LXCLASS   ', N'LXCLASS   MOODS                                                                                     ', 2, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'DIAERPOS  ', N'DIACRIT_XREF        ', N'ISUBPOS   ', N'DIACRIT6  DIAERPOS  ISUBPOS   ISUBPOS2  BREATHER                                                    ', 5, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'DIAERPOS  ', N'DIACRIT_XREF        ', N'ISUBPOS   ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 9, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     MART      PARS7                                                                           ', 3, 11);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     MLEMMA    MART      SSLEMMA                                                               ', 4, 7);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7                                                                                     ', 2, 3);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LXCLASS                                                                         ', 3, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     SSLEMMA   SSART                                                                 ', 4, 10);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, 9);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PPSMPL              ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7                                                                                     ', 2, 3);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PPSMPL              ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, 9);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PTCSMPL             ', N'UK1PI     ', N'PPMSLEMMA ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     MART      PARS7                                                                           ', 3, 11);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PTCSMPL             ', N'UK1PI     ', N'PPMSLEMMA ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7                                                                                     ', 2, 3);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PTCSMPL             ', N'UK1PI     ', N'PPMSLEMMA ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, 9);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY1COL            ', N'UK1UKCOLN ', N'FK        ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY1COL            ', N'UK1UKCOLN ', N'FILNAM    ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY1COL            ', N'UK1UKCOLN ', N'FK        ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    UKNUM     COMPORD                                                                         ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY1COL            ', N'UK1UKCOLN ', N'FILNAM    ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    UKNUM     COMPORD                                                                         ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY                ', N'UK1UKCOLN ', N'FKEYCOL   ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY                ', N'UK1UKCOLN ', N'CFILNAM   ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 4);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY                ', N'UK1UKCOLN ', N'CFILNAM   ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    UKNUM     COLNAM                                                                          ', 3, 1);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY                ', N'UK1UKCOLN ', N'FKEYCOL   ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    UKNUM     COMPORD                                                                         ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY                ', N'UK1UKCOLN ', N'CFILNAM   ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    UKNUM     COMPORD                                                                         ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'CFILFKEYNUM         ', N'UK1UK     ', N'CFILNAM   ', N'UK                  ', N'FILNAM    ', N'FILNAM    UKNUM                                                                                     ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'DUALFKEY            ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM                                                                                   ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'DUALFKEY            ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM   FORK                                                                            ', 3, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY1COL            ', N'FCOLNUM   ', N'PUK       ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY1COL            ', N'FCOLNUM   ', N'PFILNAM   ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 2);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1HLRS   ', N'SEMFUNC   ', N'HLEMREPSEM          ', N'SEMFUNC   ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 3, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1HLRS   ', N'REPORT    ', N'HLEMREPSEM          ', N'REPORT    ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 3, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1HLRS   ', N'LEMMA     ', N'HLEMREPSEM          ', N'LEMMA     ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 3, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LGOVOP ', N'LEXART    ', N'LEMGOV_OPCASE       ', N'LEXART    ', N'LEMMA     LEXART    CASEDER                                                                         ', 3, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LGOVOP ', N'CASEDER   ', N'LEMGOV_OPCASE       ', N'CASEDER   ', N'LEMMA     LEXART    CASEDER                                                                         ', 3, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1LGOVOP ', N'LEMMA     ', N'LEMGOV_OPCASE       ', N'LEMMA     ', N'LEMMA     LEXART    CASEDER                                                                         ', 3, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'SSLEMMA   ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'DSRC      ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'LEXEME              ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'SSLEMMA   ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'LEXEME              ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'LEXEME              ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'SSLEMMA   ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'SSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'SSMPL               ', N'UK1PI     ', N'SSLEMMA   ', N'PARSEDINFL          ', N'SSLEMMA   ', N'MWORD     SSLEMMA                                                                                   ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM  ', N'ROOT1     ', N'SROOTNUM            ', N'ROOT      ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM  ', N'ROOT2     ', N'SROOTNUM            ', N'ROOT      ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM2 ', N'ROOT      ', N'SROOTNUM            ', N'ROOT      ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM2 ', N'ROOT1     ', N'SROOTNUM            ', N'ROOT      ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM  ', N'ROOT      ', N'SROOTNUM            ', N'ROOT      ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM  ', N'SSLEMMA   ', N'SROOTNUM            ', N'SSLEMMA   ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM  ', N'SSART     ', N'SROOTNUM            ', N'SSART     ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM2 ', N'ROOT2     ', N'SROOTNUM            ', N'ROOT      ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM2 ', N'SSLEMMA   ', N'SROOTNUM            ', N'SSLEMMA   ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'SROOTNUM2 ', N'SSART     ', N'SROOTNUM            ', N'SSART     ', N'ROOT      SSLEMMA   SSART                                                                           ', 2, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'ESRC      ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'GNT                 ', N'UK1PI     ', N'ISRC      ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     MLEMMA    MART                                                                            ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'BTYPE2    ', N'DBTYPE    ', N'BTYPE2              ', N'BTYPE     ', N'BTYPE     BACKDOMAINBACKEXCEP                                                                       ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     MLEMMA    MART                                                                            ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'WWREL               ', N'FCOLNUM   ', N'GRPCOLNAM ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'WWREL               ', N'FCOLNUM   ', N'PCOLNAM   ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'PCASE     ', N'BTERMINDET          ', N'CASE      ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'DBTYPE    ', N'BTERMINDET          ', N'BTYPE     ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 2, 0);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'SGLFKEY             ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    FK                                                                                        ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'SGLFKEY             ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM                                                                                   ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKEY1COL            ', N'UK1FKR    ', N'PFILNAM   ', N'FKR                 ', N'FILNAM    ', N'FILNAM    FK        PFILNAM   PUK                                                                   ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKR                 ', N'FCOLNUM   ', N'PFILNAM   ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKR                 ', N'FCOLNUM   ', N'PUK       ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKR                 ', N'UK1UKCOLN ', N'FILNAM    ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', NULL, NULL);

INSERT INTO [dualfkeyreject] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [CNT], [UKNUM]) VALUES (N'FKR                 ', N'UK1UKCOLN ', N'FK        ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', NULL, NULL);

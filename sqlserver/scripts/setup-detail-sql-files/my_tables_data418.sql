INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'AUGTRUNK            ', N'UK1AUG    ', N'AUG1      ', N'AUGMENT             ', N'AUG1      ', N'AUG1      AUG2                                                                                      ', 1, 1);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'AUGTRUNK            ', N'UK1AUG    ', N'AUG2      ', N'AUGMENT             ', N'AUG2      ', N'AUG1      AUG2                                                                                      ', 1, 2);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'AUGTRUNK            ', N'UK1MLEX   ', N'MART      ', N'MLEXEME             ', N'MART      ', N'MLEMMA    MART                                                                                      ', 2, 3);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'AUGTRUNK            ', N'UK1MLEX   ', N'MLEMMA    ', N'MLEXEME             ', N'MLEMMA    ', N'MLEMMA    MART                                                                                      ', 2, 4);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'AUGTRUNK            ', N'UK1PPSUB  ', N'MART      ', N'PPMLEXEME           ', N'MART      ', N'MLEMMA    MART      PPART                                                                           ', 3, 5);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'AUGTRUNK            ', N'UK1PPSUB  ', N'MLEMMA    ', N'PPMLEXEME           ', N'MLEMMA    ', N'MLEMMA    MART      PPART                                                                           ', 3, 6);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'AUGTRUNK            ', N'UK1PPSUB  ', N'PPART     ', N'PPMLEXEME           ', N'PPART     ', N'MLEMMA    MART      PPART                                                                           ', 3, 7);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTERMINDET          ', N'UK1SUBDT  ', N'CASE      ', N'SUBDECL_TERMIN      ', N'CASE      ', N'SUBDECL   NUMB      CASE                                                                            ', 4, 8);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTERMINDET          ', N'UK1SUBDT  ', N'NUMB      ', N'SUBDECL_TERMIN      ', N'NUMB      ', N'SUBDECL   NUMB      CASE                                                                            ', 4, 9);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTERMINDET          ', N'UK1SUBDT  ', N'SUBDECL   ', N'SUBDECL_TERMIN      ', N'SUBDECL   ', N'SUBDECL   NUMB      CASE                                                                            ', 4, 10);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTERMINDET          ', N'UK1SUBDT  ', N'CASE      ', N'SUBDECL_TERMIN      ', N'CASE      ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 5, 11);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTERMINDET          ', N'UK1SUBDT  ', N'NUMB      ', N'SUBDECL_TERMIN      ', N'NUMB      ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 5, 12);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTERMINDET          ', N'UK1SUBDT  ', N'SUBDECL   ', N'SUBDECL_TERMIN      ', N'SUBDECL   ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 5, 13);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTERMINDET          ', N'UK1SUBDT  ', N'TERMEXCEP ', N'SUBDECL_TERMIN      ', N'TERMEXCEP ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 5, 14);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTYPE               ', N'UK1BTYPDCL', N'BTYPE     ', N'BTYPESUBDECL3G      ', N'BTYPE     ', N'BTYPE     SUBDECL3G                                                                                 ', 6, 15);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'BTYPE               ', N'UK1BTYPDCL', N'SUBDECL3G ', N'BTYPESUBDECL3G      ', N'SUBDECL3G ', N'BTYPE     SUBDECL3G                                                                                 ', 6, 16);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CJUG_TERMIN         ', N'UK1BTYPDCL', N'BTYPE     ', N'BTYPESUBDECL3G      ', N'BTYPE     ', N'BTYPE     SUBDECL3G                                                                                 ', 7, 17);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CJUG_TERMIN         ', N'UK1BTYPDCL', N'SUBDECL3G ', N'BTYPESUBDECL3G      ', N'SUBDECL3G ', N'BTYPE     SUBDECL3G                                                                                 ', 7, 18);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTLEM             ', N'UK1CNSTP  ', N'CNSTNUM   ', N'CNSTPMAST           ', N'CNSTNUM   ', N'CNSTNUM   CNSTPART                                                                                  ', 8, 19);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTLEM             ', N'UK1CNSTP  ', N'CNSTPART  ', N'CNSTPMAST           ', N'CNSTPART  ', N'CNSTNUM   CNSTPART                                                                                  ', 8, 20);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTPART5           ', N'UK1CNSTP  ', N'CNSTNUM   ', N'CNSTPMAST           ', N'CNSTNUM   ', N'CNSTNUM   CNSTPART                                                                                  ', 9, 21);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTPART5           ', N'UK1CNSTP  ', N'CNSTPART  ', N'CNSTPMAST           ', N'CNSTPART  ', N'CNSTNUM   CNSTPART                                                                                  ', 9, 22);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTPREPORT         ', N'UK1CNSTP  ', N'CNSTNUM   ', N'CNSTPMAST           ', N'CNSTNUM   ', N'CNSTNUM   CNSTPART                                                                                  ', 10, 23);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTPREPORT         ', N'UK1CNSTP  ', N'CNSTPART  ', N'CNSTPMAST           ', N'CNSTPART  ', N'CNSTNUM   CNSTPART                                                                                  ', 10, 24);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTPREPORT2        ', N'UK1CNSTP  ', N'CNSTNUM   ', N'CNSTPMAST           ', N'CNSTNUM   ', N'CNSTNUM   CNSTPART                                                                                  ', 11, 25);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTPREPORT2        ', N'UK1CNSTP  ', N'CNSTPART  ', N'CNSTPMAST           ', N'CNSTPART  ', N'CNSTNUM   CNSTPART                                                                                  ', 11, 26);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTRULES           ', N'UK1CNSTP  ', N'CNSTNUM   ', N'CNSTPMAST           ', N'CNSTNUM   ', N'CNSTNUM   CNSTPART                                                                                  ', 12, 27);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'CNSTRULES           ', N'UK1CNSTP  ', N'CNSTPART  ', N'CNSTPMAST           ', N'CNSTPART  ', N'CNSTNUM   CNSTPART                                                                                  ', 12, 28);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEY            ', N'FKEY1COL  ', N'FILNAM    ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    FK                                                                                        ', 13, 29);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEY            ', N'FKEY1COL  ', N'FK        ', N'FKEY1COL            ', N'FK        ', N'FILNAM    FK                                                                                        ', 13, 30);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEY            ', N'FKEY1COL  ', N'FILNAM    ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM                                                                                   ', 14, 31);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEY            ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'PFILNAM   ', N'FILNAM    PFILNAM                                                                                   ', 14, 32);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEY            ', N'UK1DUALUK ', N'PFILNAM   ', N'DUALUK              ', N'FILNAM    ', N'FILNAM    COLNAM    UKCOLS                                                                          ', 15, 33);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEY            ', N'UK1DUALUK ', N'PUK       ', N'DUALUK              ', N'COLNAM    ', N'FILNAM    COLNAM    UKCOLS                                                                          ', 15, 34);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEY            ', N'UK1DUALUK ', N'UKCOLS    ', N'DUALUK              ', N'UKCOLS    ', N'FILNAM    COLNAM    UKCOLS                                                                          ', 15, 35);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEYM           ', N'UK1DUALFK ', N'FILNAM    ', N'DUALFKEY            ', N'FILNAM    ', N'FILNAM    FK        UKCOLS                                                                          ', 16, 36);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEYM           ', N'UK1DUALFK ', N'FK        ', N'DUALFKEY            ', N'FK        ', N'FILNAM    FK        UKCOLS                                                                          ', 16, 37);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEYM           ', N'UK1DUALFK ', N'UKCOLS    ', N'DUALFKEY            ', N'UKCOLS    ', N'FILNAM    FK        UKCOLS                                                                          ', 16, 38);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEYM           ', N'UK1DUALFK ', N'FILNAM    ', N'DUALFKEY            ', N'FILNAM    ', N'FILNAM    PFILNAM   UKCOLS                                                                          ', 17, 39);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEYM           ', N'UK1DUALFK ', N'PFILNAM   ', N'DUALFKEY            ', N'PFILNAM   ', N'FILNAM    PFILNAM   UKCOLS                                                                          ', 17, 40);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALFKEYM           ', N'UK1DUALFK ', N'UKCOLS    ', N'DUALFKEY            ', N'UKCOLS    ', N'FILNAM    PFILNAM   UKCOLS                                                                          ', 17, 41);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALUK              ', N'UK1UK     ', N'FILNAM    ', N'UK                  ', N'FILNAM    ', N'FILNAM    UKCOLS    UKWHERE                                                                         ', 18, 42);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALUK              ', N'UK1UK     ', N'UKCOLS    ', N'UK                  ', N'UKCOLS    ', N'FILNAM    UKCOLS    UKWHERE                                                                         ', 18, 43);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALUK              ', N'UK1UK     ', N'UKWHERE   ', N'UK                  ', N'UKWHERE   ', N'FILNAM    UKCOLS    UKWHERE                                                                         ', 18, 44);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALUK              ', N'UK1UKCOLN ', N'COLNAM    ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 19, 45);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'DUALUK              ', N'UK1UKCOLN ', N'FILNAM    ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 19, 46);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'FCOLNUM   ', N'FILNAM    ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 20, 47);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'FCOLNUM   ', N'FK        ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 20, 48);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'UK1FKR    ', N'FILNAM    ', N'FKR                 ', N'FILNAM    ', N'FILNAM    FK        PFILNAM   PUK                                                                   ', 21, 49);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'UK1FKR    ', N'FK        ', N'FKR                 ', N'FK        ', N'FILNAM    FK        PFILNAM   PUK                                                                   ', 21, 50);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'UK1FKR    ', N'PFILNAM   ', N'FKR                 ', N'PFILNAM   ', N'FILNAM    FK        PFILNAM   PUK                                                                   ', 21, 51);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'UK1FKR    ', N'PUK       ', N'FKR                 ', N'PUK       ', N'FILNAM    FK        PFILNAM   PUK                                                                   ', 21, 52);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'UK1UKCOLN ', N'PFILNAM   ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 22, 53);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKEY1COL            ', N'UK1UKCOLN ', N'PUK       ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 22, 54);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKR                 ', N'FCOLNUM   ', N'FILNAM    ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 23, 55);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKR                 ', N'FCOLNUM   ', N'FK        ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 23, 56);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKR                 ', N'UK1UKCOLN ', N'PFILNAM   ', N'UKCOLNAM            ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 24, 57);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'FKR                 ', N'UK1UKCOLN ', N'PUK       ', N'UKCOLNAM            ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 24, 58);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'BREATHER  ', N'DIACRIT_XREF        ', N'BREATHER  ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 59);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'CAP       ', N'DIACRIT_XREF        ', N'CAP       ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 60);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'DIAERPOS  ', N'DIACRIT_XREF        ', N'DIAERPOS  ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 61);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'FGACC1    ', N'DIACRIT_XREF        ', N'FGACC     ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 62);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'GCACCPOS  ', N'DIACRIT_XREF        ', N'ISUBPOS   ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 63);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'GCACCPOS  ', N'DIACRIT_XREF        ', N'GCACCPOS  ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 64);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'GCACCPOS2 ', N'DIACRIT_XREF        ', N'ISUBPOS   ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 65);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'GCACCPOS2 ', N'DIACRIT_XREF        ', N'GCACCPOS2 ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 66);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'GCELISION ', N'DIACRIT_XREF        ', N'GCELISION ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 67);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'ISUBPOS   ', N'DIACRIT_XREF        ', N'ISUBPOS   ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 68);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GC2                 ', N'UK1DIAC   ', N'ISUBPOS2  ', N'DIACRIT_XREF        ', N'ISUBPOS2  ', N'FGACC     GCACCPOS  CAP       GCACCPOS2 GCELISION ISUBPOS   ISUBPOS2  DIAERPOS  BREATHER            ', 25, 69);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'ARTICULAR ', N'ART       ', N'ARTICULAR           ', N'ART       ', N'ART       ARTP                                                                                      ', 26, 70);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'ARTICULAR ', N'ARTP      ', N'ARTICULAR           ', N'ARTP      ', N'ART       ARTP                                                                                      ', 26, 71);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'DUSC      ', N'DFUNC     ', N'DUSC                ', N'DFUNC     ', N'LXCAT     DFUNC                                                                                     ', 27, 72);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'DUSC      ', N'LXCAT     ', N'DUSC                ', N'LXCAT     ', N'LXCAT     DFUNC                                                                                     ', 27, 73);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'FPAIR     ', N'DFUNC     ', N'FPAIR               ', N'DFUNC     ', N'DFUNC     REPHFUNC                                                                                  ', 28, 74);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'FPAIR     ', N'REPHFUNC  ', N'FPAIR               ', N'REPHFUNC  ', N'DFUNC     REPHFUNC                                                                                  ', 28, 75);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'HCFUNCSET ', N'DHCFUNC   ', N'HCFUNCSET           ', N'DHCFUNC   ', N'DHCFUNC   NHCFUNC                                                                                   ', 29, 76);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'HCFUNCSET ', N'NHCFUNC   ', N'HCFUNCSET           ', N'NHCFUNC   ', N'DHCFUNC   NHCFUNC                                                                                   ', 29, 77);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'HCUSC     ', N'DHCFUNC   ', N'HCUSC               ', N'DHCFUNC   ', N'LXCAT     DHCFUNC   NHCFUNC                                                                         ', 30, 78);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'HCUSC     ', N'LXCAT     ', N'HCUSC               ', N'LXCAT     ', N'LXCAT     DHCFUNC   NHCFUNC                                                                         ', 30, 79);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'HCUSC     ', N'NHCFUNC   ', N'HCUSC               ', N'NHCFUNC   ', N'LXCAT     DHCFUNC   NHCFUNC                                                                         ', 30, 80);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'HUSC      ', N'HLXCAT    ', N'HUSC                ', N'HLXCAT    ', N'HLXCAT    REPHFUNC                                                                                  ', 31, 81);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'HUSC      ', N'REPHFUNC  ', N'HUSC                ', N'REPHFUNC  ', N'HLXCAT    REPHFUNC                                                                                  ', 31, 82);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXACFPAIR ', N'ACFPAIR   ', N'LXACFPAIR           ', N'ACFPAIR   ', N'LXCAT     ACFPAIR                                                                                   ', 32, 83);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXACFPAIR ', N'LXCAT     ', N'LXACFPAIR           ', N'LXCAT     ', N'LXCAT     ACFPAIR                                                                                   ', 32, 84);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'ACFPAIR   ', N'LXSTRUCTYP          ', N'ACFPAIR   ', N'HCUSC     ACFPAIR                                                                                   ', 33, 85);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'HCUSC     ', N'LXSTRUCTYP          ', N'HCUSC     ', N'HCUSC     ACFPAIR                                                                                   ', 33, 86);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'ACFPAIR   ', N'LXSTRUCTYP          ', N'ACFPAIR   ', N'LXCAT     ACFPAIR   DHCFUNC   NHCFUNC                                                               ', 34, 87);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'DHCFUNC   ', N'LXSTRUCTYP          ', N'DHCFUNC   ', N'LXCAT     ACFPAIR   DHCFUNC   NHCFUNC                                                               ', 34, 88);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'LXCAT     ', N'LXSTRUCTYP          ', N'LXCAT     ', N'LXCAT     ACFPAIR   DHCFUNC   NHCFUNC                                                               ', 34, 89);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'LXSTRUCTYP', N'NHCFUNC   ', N'LXSTRUCTYP          ', N'NHCFUNC   ', N'LXCAT     ACFPAIR   DHCFUNC   NHCFUNC                                                               ', 34, 90);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'PARS7     ', N'CASE      ', N'PARS7               ', N'CASE      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 35, 91);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'PARS7     ', N'GEND      ', N'PARS7               ', N'GEND      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 35, 92);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'PARS7     ', N'MOOD      ', N'PARS7               ', N'MOOD      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 35, 93);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'PARS7     ', N'NUMB      ', N'PARS7               ', N'NUMB      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 35, 94);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'PARS7     ', N'PERS      ', N'PARS7               ', N'PERS      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 35, 95);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'PARS7     ', N'TENS      ', N'PARS7               ', N'TENS      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 35, 96);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'PARS7     ', N'VOIC      ', N'PARS7               ', N'VOIC      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 35, 97);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'SECT      ', N'SECTINIS  ', N'SECT                ', N'SECTINIS  ', N'UNIT      SECTINIS                                                                                  ', 36, 98);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'SECT      ', N'UNIT      ', N'SECT                ', N'UNIT      ', N'UNIT      SECTINIS                                                                                  ', 36, 99);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'STRUCTYP  ', N'CLASS     ', N'STRUCTYP            ', N'CLASS     ', N'CLASS     LXSTRUCTYP                                                                                ', 37, 100);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'STRUCTYP  ', N'LXSTRUCTYP', N'STRUCTYP            ', N'LXSTRUCTYP', N'CLASS     LXSTRUCTYP                                                                                ', 37, 101);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'TV        ', N'TENS      ', N'TVPPART             ', N'TENS      ', N'TENS      VOIC                                                                                      ', 38, 102);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'TV        ', N'VOIC      ', N'TVPPART             ', N'VOIC      ', N'TENS      VOIC                                                                                      ', 38, 103);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1LEX    ', N'LEMMA     ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 39, 104);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1LEX    ', N'LEXART    ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 39, 105);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1LRS    ', N'LEMMA     ', N'LEMREPSEM           ', N'LEMMA     ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 40, 106);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1LRS    ', N'REPORT    ', N'LEMREPSEM           ', N'REPORT    ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 40, 107);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1LRS    ', N'SEMFUNC   ', N'LEMREPSEM           ', N'SEMFUNC   ', N'LEMMA     REPORT    SEMFUNC                                                                         ', 40, 108);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 41, 109);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEXART    ', N'PARSEDINFL          ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 41, 110);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'LEMMA     ', N'LEMMA     LEXART    PARS7                                                                           ', 42, 111);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEXART    ', N'PARSEDINFL          ', N'LEXART    ', N'LEMMA     LEXART    PARS7                                                                           ', 42, 112);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARS7     ', N'PARSEDINFL          ', N'PARS7     ', N'LEMMA     LEXART    PARS7                                                                           ', 42, 113);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'NTWORD    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7                                                                                     ', 43, 114);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARS7     ', N'PARSEDINFL          ', N'PARS7     ', N'MWORD     PARS7                                                                                     ', 43, 115);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'LEMMA     ', N'MWORD     PARS7     LEMMA                                                                           ', 44, 116);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'NTWORD    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA                                                                           ', 44, 117);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARS7     ', N'PARSEDINFL          ', N'PARS7     ', N'MWORD     PARS7     LEMMA                                                                           ', 44, 118);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'LEMMA     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 45, 119);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LEXART    ', N'PARSEDINFL          ', N'LEXART    ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 45, 120);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'NTWORD    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 45, 121);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARS7     ', N'PARSEDINFL          ', N'PARS7     ', N'MWORD     PARS7     LEMMA     LEXART                                                                ', 45, 122);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'LXCLASS   ', N'PARSEDINFL          ', N'LXCLASS   ', N'MWORD     PARS7     LXCLASS                                                                         ', 46, 123);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'NTWORD    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     LXCLASS                                                                         ', 46, 124);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARS7     ', N'PARSEDINFL          ', N'PARS7     ', N'MWORD     PARS7     LXCLASS                                                                         ', 46, 125);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'NTWORD    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     PARS7     SSLEMMA   SSART                                                                 ', 47, 126);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'PARS7     ', N'PARSEDINFL          ', N'PARS7     ', N'MWORD     PARS7     SSLEMMA   SSART                                                                 ', 47, 127);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'SSART     ', N'MWORD     PARS7     SSLEMMA   SSART                                                                 ', 47, 128);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'NTWORD    ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     SSLEMMA                                                                                   ', 48, 129);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 49, 130);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1REPCC  ', N'CLASS     ', N'REPORTCC            ', N'CLASS     ', N'REPORT    HCLASS    CLASS                                                                           ', 50, 131);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1REPCC  ', N'HCLASS    ', N'REPORTCC            ', N'HCLASS    ', N'REPORT    HCLASS    CLASS                                                                           ', 50, 132);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1REPCC  ', N'REPORT    ', N'REPORTCC            ', N'REPORT    ', N'REPORT    HCLASS    CLASS                                                                           ', 50, 133);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1REPSEM ', N'REPORT    ', N'REPSEMFUNC          ', N'REPORT    ', N'REPORT    SEMFUNC                                                                                   ', 51, 134);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1REPSEM ', N'SEMFUNC   ', N'REPSEMFUNC          ', N'SEMFUNC   ', N'REPORT    SEMFUNC                                                                                   ', 51, 135);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1SSMPL  ', N'SSART     ', N'SSMPL               ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 52, 136);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'UK1SSMPL  ', N'SSLEMMA   ', N'SSMPL               ', N'SSLEMMA   ', N'SSLEMMA   SSART                                                                                     ', 52, 137);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'USCPAIR   ', N'FPAIR     ', N'USCPAIR             ', N'FPAIR     ', N'LXCAT     HLXCAT    FPAIR                                                                           ', 53, 138);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'USCPAIR   ', N'HLXCAT    ', N'USCPAIR             ', N'HLXCAT    ', N'LXCAT     HLXCAT    FPAIR                                                                           ', 53, 139);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'GNT                 ', N'USCPAIR   ', N'LXCAT     ', N'USCPAIR             ', N'LXCAT     ', N'LXCAT     HLXCAT    FPAIR                                                                           ', 53, 140);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'HCUSC               ', N'HCFUNCSET ', N'DHCFUNC   ', N'HCFUNCSET           ', N'DHCFUNC   ', N'DHCFUNC   NHCFUNC                                                                                   ', 54, 141);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'HCUSC               ', N'HCFUNCSET ', N'NHCFUNC   ', N'HCFUNCSET           ', N'NHCFUNC   ', N'DHCFUNC   NHCFUNC                                                                                   ', 54, 142);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'HLEMREPSEM          ', N'UK1REPSEM ', N'REPORT    ', N'REPSEMFUNC          ', N'REPORT    ', N'REPORT    SEMFUNC                                                                                   ', 55, 143);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'HLEMREPSEM          ', N'UK1REPSEM ', N'SEMFUNC   ', N'REPSEMFUNC          ', N'SEMFUNC   ', N'REPORT    SEMFUNC                                                                                   ', 55, 144);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'ACC1POS   ', N'DIACRIT_XREF        ', N'ACC1POS   ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 145);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'ACC2POS   ', N'DIACRIT_XREF        ', N'ACC2POS   ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 146);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'ACCENT    ', N'DIACRIT_XREF        ', N'ACCENT    ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 147);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'BREATHER  ', N'DIACRIT_XREF        ', N'BREATHER  ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 148);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'DIERPOS   ', N'DIACRIT_XREF        ', N'DIERPOS   ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 149);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'ELISION   ', N'DIACRIT_XREF        ', N'ELISION   ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 150);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'IOTASPOS1 ', N'DIACRIT_XREF        ', N'IOTASPOS1 ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 151);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'IOTASPOS2 ', N'DIACRIT_XREF        ', N'IOTASPOS2 ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 152);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INFL                ', N'UK1DIAC   ', N'UPPER     ', N'DIACRIT_XREF        ', N'UPPER     ', N'ACCENT    ACC1POS   UPPER     ACC2POS   ELISION   IOTASPOS1 IOTASPOS2 DIERPOS   BREATHER            ', 56, 153);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FCOLNUM   ', N'PCOLNAM   ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 57, 154);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FCOLNUM   ', N'PFILNAM   ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 57, 155);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'FILNAM    ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    FK                                                                                        ', 58, 156);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'FK        ', N'FKEY1COL            ', N'FK        ', N'FILNAM    FK                                                                                        ', 58, 157);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'FILNAM    ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM                                                                                   ', 59, 158);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'PFILNAM   ', N'FILNAM    PFILNAM                                                                                   ', 59, 159);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'FILNAM    ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM   FORK                                                                            ', 60, 160);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'FORK      ', N'FKEY1COL            ', N'FORK      ', N'FILNAM    PFILNAM   FORK                                                                            ', 60, 161);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'INHERITCOL          ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'PFILNAM   ', N'FILNAM    PFILNAM   FORK                                                                            ', 60, 162);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEMGOV_OPCASE       ', N'UK1LEX    ', N'LEMMA     ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 61, 163);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEMGOV_OPCASE       ', N'UK1LEX    ', N'LEXART    ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 61, 164);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEMREPSEM           ', N'UK1REPSEM ', N'REPORT    ', N'REPSEMFUNC          ', N'REPORT    ', N'REPORT    SEMFUNC                                                                                   ', 62, 165);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEMREPSEM           ', N'UK1REPSEM ', N'SEMFUNC   ', N'REPSEMFUNC          ', N'SEMFUNC   ', N'REPORT    SEMFUNC                                                                                   ', 62, 166);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEXEME              ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 63, 167);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEXEME              ', N'UK1PI     ', N'LEXART    ', N'PARSEDINFL          ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 63, 168);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEXEME              ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 64, 169);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEXEME              ', N'UK1SSMPL  ', N'SSART     ', N'SSMPL               ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 65, 170);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEXEME              ', N'UK1SSMPL  ', N'SSLEMMA   ', N'SSMPL               ', N'SSLEMMA   ', N'SSLEMMA   SSART                                                                                     ', 65, 171);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEXEMEV             ', N'UK1LEX    ', N'LEMMA     ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 66, 172);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LEXEMEV             ', N'UK1LEX    ', N'LEXART    ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 66, 173);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXACFPAIR           ', N'ACFPAIR   ', N'ACDFUNC   ', N'ACFPAIR             ', N'ACDFUNC   ', N'ACDFUNC   REPHFUNC                                                                                  ', 67, 174);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXACFPAIR           ', N'ACFPAIR   ', N'REPHFUNC  ', N'ACFPAIR             ', N'REPHFUNC  ', N'ACDFUNC   REPHFUNC                                                                                  ', 67, 175);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'ACFPAIR   ', N'ACDFUNC   ', N'ACFPAIR             ', N'ACDFUNC   ', N'ACDFUNC   FPAIR                                                                                     ', 68, 176);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'ACFPAIR   ', N'FPAIR     ', N'ACFPAIR             ', N'FPAIR     ', N'ACDFUNC   FPAIR                                                                                     ', 68, 177);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'ACFPAIR   ', N'ACDFUNC   ', N'ACFPAIR             ', N'ACDFUNC   ', N'ACDFUNC   REPHFUNC                                                                                  ', 69, 178);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'ACFPAIR   ', N'REPHFUNC  ', N'ACFPAIR             ', N'REPHFUNC  ', N'ACDFUNC   REPHFUNC                                                                                  ', 69, 179);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'DUSC      ', N'DFUNC     ', N'DUSC                ', N'DFUNC     ', N'LXCAT     DFUNC                                                                                     ', 70, 180);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'DUSC      ', N'LXCAT     ', N'DUSC                ', N'LXCAT     ', N'LXCAT     DFUNC                                                                                     ', 70, 181);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'FPAIR     ', N'DFUNC     ', N'FPAIR               ', N'DFUNC     ', N'DFUNC     REPHFUNC                                                                                  ', 71, 182);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'FPAIR     ', N'REPHFUNC  ', N'FPAIR               ', N'REPHFUNC  ', N'DFUNC     REPHFUNC                                                                                  ', 71, 183);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'HCFUNCSET ', N'DHCFUNC   ', N'HCFUNCSET           ', N'DHCFUNC   ', N'DHCFUNC   NHCFUNC                                                                                   ', 72, 184);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'HCFUNCSET ', N'NHCFUNC   ', N'HCFUNCSET           ', N'NHCFUNC   ', N'DHCFUNC   NHCFUNC                                                                                   ', 72, 185);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'HCUSC     ', N'DHCFUNC   ', N'HCUSC               ', N'DHCFUNC   ', N'LXCAT     DHCFUNC   NHCFUNC                                                                         ', 73, 186);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'HCUSC     ', N'LXCAT     ', N'HCUSC               ', N'LXCAT     ', N'LXCAT     DHCFUNC   NHCFUNC                                                                         ', 73, 187);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'HCUSC     ', N'NHCFUNC   ', N'HCUSC               ', N'NHCFUNC   ', N'LXCAT     DHCFUNC   NHCFUNC                                                                         ', 73, 188);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'LXACFPAIR ', N'ACDFUNC   ', N'LXACFPAIR           ', N'ACDFUNC   ', N'LXCAT     ACDFUNC   REPHFUNC                                                                        ', 74, 189);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'LXACFPAIR ', N'LXCAT     ', N'LXACFPAIR           ', N'LXCAT     ', N'LXCAT     ACDFUNC   REPHFUNC                                                                        ', 74, 190);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'LXACFPAIR ', N'REPHFUNC  ', N'LXACFPAIR           ', N'REPHFUNC  ', N'LXCAT     ACDFUNC   REPHFUNC                                                                        ', 74, 191);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'LXACFPAIR ', N'ACFPAIR   ', N'LXACFPAIR           ', N'ACFPAIR   ', N'LXCAT     ACFPAIR                                                                                   ', 75, 192);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'LXSTRUCTYP          ', N'LXACFPAIR ', N'LXCAT     ', N'LXACFPAIR           ', N'LXCAT     ', N'LXCAT     ACFPAIR                                                                                   ', 75, 193);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MEMOS               ', N'FCOLNUM   ', N'COLNAM    ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 76, 194);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MEMOS               ', N'FCOLNUM   ', N'FILNAM    ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 76, 195);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1LEX    ', N'LEMMA     ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 77, 196);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1LEX    ', N'LEXART    ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 77, 197);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1MSMPL  ', N'MART      ', N'MSMPL               ', N'MART      ', N'MSLEMMA   MART                                                                                      ', 78, 198);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1MSMPL  ', N'MSLEMMA   ', N'MSMPL               ', N'MSLEMMA   ', N'MSLEMMA   MART                                                                                      ', 78, 199);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'LEMMA     ', N'PARSEDINFL          ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 79, 200);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'LEXART    ', N'PARSEDINFL          ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 79, 201);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MART      ', N'PARSEDINFL          ', N'MART      ', N'MLEMMA    MART                                                                                      ', 80, 202);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MLEMMA    ', N'MLEMMA    MART                                                                                      ', 80, 203);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MART      ', N'PARSEDINFL          ', N'MART      ', N'MWORD     MLEMMA    MART                                                                            ', 81, 204);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MLEMMA    ', N'MWORD     MLEMMA    MART                                                                            ', 81, 205);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSCJUG_TERMIN       ', N'MSCJUGPPRT', N'CJUG      ', N'MSCJUGPPRT          ', N'CJUG      ', N'MSCJUG    CJUG                                                                                      ', 82, 206);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSCJUG_TERMIN       ', N'MSCJUGPPRT', N'MSCJUG    ', N'MSCJUGPPRT          ', N'MSCJUG    ', N'MSCJUG    CJUG                                                                                      ', 82, 207);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSCJUG_TERMIN       ', N'UK1CJUGT  ', N'CJUG      ', N'CJUG_TERMIN         ', N'CJUG      ', N'CJUG      PARS7                                                                                     ', 83, 208);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSCJUG_TERMIN       ', N'UK1CJUGT  ', N'PARS7     ', N'CJUG_TERMIN         ', N'PARS7     ', N'CJUG      PARS7                                                                                     ', 83, 209);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSCJUG_TERMIN       ', N'UK1CJUGT  ', N'CJUG      ', N'CJUG_TERMIN         ', N'CJUG      ', N'CJUG      PARS7     TERMEXCEP                                                                       ', 84, 210);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSCJUG_TERMIN       ', N'UK1CJUGT  ', N'PARS7     ', N'CJUG_TERMIN         ', N'PARS7     ', N'CJUG      PARS7     TERMEXCEP                                                                       ', 84, 211);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSCJUG_TERMIN       ', N'UK1CJUGT  ', N'TERMEXCEP ', N'CJUG_TERMIN         ', N'TERMEXCEP ', N'CJUG      PARS7     TERMEXCEP                                                                       ', 84, 212);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSMPL               ', N'UK1PI     ', N'MART      ', N'PARSEDINFL          ', N'MART      ', N'MSLEMMA   MART      MSLXDECL                                                                        ', 85, 213);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSMPL               ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MSLEMMA   ', N'MSLEMMA   MART      MSLXDECL                                                                        ', 85, 214);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSMPL               ', N'UK1PI     ', N'MSLXDECL  ', N'PARSEDINFL          ', N'MSLXDECL  ', N'MSLEMMA   MART      MSLXDECL                                                                        ', 85, 215);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSMPL               ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 86, 216);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSMPL               ', N'UK1SSMPL  ', N'SSART     ', N'SSMPL               ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 87, 217);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'MSMPL               ', N'UK1SSMPL  ', N'SSLEMMA   ', N'SSMPL               ', N'SSLEMMA   ', N'SSLEMMA   SSART                                                                                     ', 87, 218);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'NAMESEARCH          ', N'FCOLNUM   ', N'COLNAM    ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 88, 219);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'NAMESEARCH          ', N'FCOLNUM   ', N'FILNAM    ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 88, 220);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARS7               ', N'TV        ', N'TENS      ', N'TVPPART             ', N'TENS      ', N'TENS      VOIC                                                                                      ', 89, 221);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARS7               ', N'TV        ', N'VOIC      ', N'TVPPART             ', N'VOIC      ', N'TENS      VOIC                                                                                      ', 89, 222);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'BACKEXCEP ', N'BTERMINDET          ', N'BACKEXCEP ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 90, 223);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'BTYPE     ', N'BTERMINDET          ', N'BTYPE     ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 90, 224);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'CASE      ', N'BTERMINDET          ', N'CASE      ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 90, 225);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'NUMB      ', N'BTERMINDET          ', N'NUMB      ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 90, 226);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'SUBDECL   ', N'BTERMINDET          ', N'SUBDECL   ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 90, 227);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTERMINDET', N'TERMEXCEP ', N'BTERMINDET          ', N'TERMEXCEP ', N'SUBDECL   BTYPE     NUMB      CASE      BACKEXCEP TERMEXCEP                                         ', 90, 228);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTYPE2    ', N'BACKDOMAIN', N'BTYPE2              ', N'BACKDOMAIN', N'BTYPE     BACKDOMAINBACKEXCEP                                                                       ', 91, 229);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTYPE2    ', N'BACKEXCEP ', N'BTYPE2              ', N'BACKEXCEP ', N'BTYPE     BACKDOMAINBACKEXCEP                                                                       ', 91, 230);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'BTYPE2    ', N'BTYPE     ', N'BTYPE2              ', N'BTYPE     ', N'BTYPE     BACKDOMAINBACKEXCEP                                                                       ', 91, 231);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'MSCJUGPPRT', N'CJUG      ', N'MSCJUGPPRT          ', N'CJUG      ', N'MSCJUG    CJUG                                                                                      ', 92, 232);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'MSCJUGPPRT', N'MSCJUG    ', N'MSCJUGPPRT          ', N'MSCJUG    ', N'MSCJUG    CJUG                                                                                      ', 92, 233);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'CASE      ', N'PARS7               ', N'CASE      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 93, 234);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'GEND      ', N'PARS7               ', N'GEND      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 93, 235);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'MOOD      ', N'PARS7               ', N'MOOD      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 93, 236);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'NUMB      ', N'PARS7               ', N'NUMB      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 93, 237);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'PERS      ', N'PARS7               ', N'PERS      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 93, 238);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'TENS      ', N'PARS7               ', N'TENS      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 93, 239);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARS7     ', N'VOIC      ', N'PARS7               ', N'VOIC      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 93, 240);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'CASE      ', N'PARS7               ', N'CASE      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 94, 241);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'GEND      ', N'PARS7               ', N'GEND      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 94, 242);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'MOOD      ', N'PARS7               ', N'MOOD      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 94, 243);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'NUMB      ', N'PARS7               ', N'NUMB      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 94, 244);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'PERS      ', N'PARS7               ', N'PERS      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 94, 245);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'TENS      ', N'PARS7               ', N'TENS      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 94, 246);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PARSORD   ', N'VOIC      ', N'PARS7               ', N'VOIC      ', N'TENS      VOIC      MOOD      PERS      NUMB      GEND      CASE                                    ', 94, 247);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PRESAORDIF', N'PSTEM1    ', N'PRESAORDIF          ', N'PSTEM1    ', N'PSTEM3    PSTEM1                                                                                    ', 95, 248);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'PRESAORDIF', N'PSTEM3    ', N'PRESAORDIF          ', N'PSTEM3    ', N'PSTEM3    PSTEM1                                                                                    ', 95, 249);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GN', N'GEND      ', N'SUBDECL3GN          ', N'GEND      ', N'SUBDECL3G GEND                                                                                      ', 96, 250);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GN', N'SUBDECL3G ', N'SUBDECL3GN          ', N'SUBDECL3G ', N'SUBDECL3G GEND                                                                                      ', 96, 251);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GT', N'CASE      ', N'SUBDECL3G_TERMIN    ', N'CASE      ', N'SUBDECL3G GEND      NUMB      CASE      TERMEXCEP                                                   ', 97, 252);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GT', N'GEND      ', N'SUBDECL3G_TERMIN    ', N'GEND      ', N'SUBDECL3G GEND      NUMB      CASE      TERMEXCEP                                                   ', 97, 253);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GT', N'NUMB      ', N'SUBDECL3G_TERMIN    ', N'NUMB      ', N'SUBDECL3G GEND      NUMB      CASE      TERMEXCEP                                                   ', 97, 254);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GT', N'SUBDECL3G ', N'SUBDECL3G_TERMIN    ', N'SUBDECL3G ', N'SUBDECL3G GEND      NUMB      CASE      TERMEXCEP                                                   ', 97, 255);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECL3GT', N'TERMEXCEP ', N'SUBDECL3G_TERMIN    ', N'TERMEXCEP ', N'SUBDECL3G GEND      NUMB      CASE      TERMEXCEP                                                   ', 97, 256);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECLCG ', N'CLASS     ', N'SUBDECL3G_CLASSGEND ', N'CLASS     ', N'SUBDECL3G CLASS     GEND                                                                            ', 98, 257);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECLCG ', N'GEND      ', N'SUBDECL3G_CLASSGEND ', N'GEND      ', N'SUBDECL3G CLASS     GEND                                                                            ', 98, 258);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'SUBDECLCG ', N'SUBDECL3G ', N'SUBDECL3G_CLASSGEND ', N'SUBDECL3G ', N'SUBDECL3G CLASS     GEND                                                                            ', 98, 259);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'TV        ', N'TENS      ', N'TVPPART             ', N'TENS      ', N'TENS      VOIC                                                                                      ', 99, 260);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'TV        ', N'VOIC      ', N'TVPPART             ', N'VOIC      ', N'TENS      VOIC                                                                                      ', 99, 261);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUG    ', N'AUG1      ', N'AUGMENT             ', N'AUG1      ', N'AUG1      AUG2                                                                                      ', 100, 262);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUG    ', N'AUG2      ', N'AUGMENT             ', N'AUG2      ', N'AUG1      AUG2                                                                                      ', 100, 263);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'AUG       ', N'AUGTRUNK            ', N'AUG       ', N'MLEMMA    MART      PPART     AUG                                                                   ', 101, 264);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'MART      ', N'AUGTRUNK            ', N'MART      ', N'MLEMMA    MART      PPART     AUG                                                                   ', 101, 265);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'MLEMMA    ', N'AUGTRUNK            ', N'MLEMMA    ', N'MLEMMA    MART      PPART     AUG                                                                   ', 101, 266);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'PPART     ', N'AUGTRUNK            ', N'PPART     ', N'MLEMMA    MART      PPART     AUG                                                                   ', 101, 267);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'AUG       ', N'AUGTRUNK            ', N'AUG       ', N'PPMLEMMA  TRUNK     AUG       MART                                                                  ', 102, 268);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'MART      ', N'AUGTRUNK            ', N'MART      ', N'PPMLEMMA  TRUNK     AUG       MART                                                                  ', 102, 269);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'PPMLEMMA  ', N'AUGTRUNK            ', N'PPMLEMMA  ', N'PPMLEMMA  TRUNK     AUG       MART                                                                  ', 102, 270);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1AUGT   ', N'TRUNK     ', N'AUGTRUNK            ', N'TRUNK     ', N'PPMLEMMA  TRUNK     AUG       MART                                                                  ', 102, 271);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1BTYPDCL', N'BTYPE     ', N'BTYPESUBDECL3G      ', N'BTYPE     ', N'BTYPE     SUBDECL3G                                                                                 ', 103, 272);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1BTYPDCL', N'SUBDECL3G ', N'BTYPESUBDECL3G      ', N'SUBDECL3G ', N'BTYPE     SUBDECL3G                                                                                 ', 103, 273);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1CJUGT  ', N'CJUG      ', N'CJUG_TERMIN         ', N'CJUG      ', N'CJUG      PARS7                                                                                     ', 104, 274);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1CJUGT  ', N'PARS7     ', N'CJUG_TERMIN         ', N'PARS7     ', N'CJUG      PARS7                                                                                     ', 104, 275);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1CJUGT  ', N'CJUG      ', N'CJUG_TERMIN         ', N'CJUG      ', N'CJUG      PARS7     TERMEXCEP                                                                       ', 105, 276);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1CJUGT  ', N'PARS7     ', N'CJUG_TERMIN         ', N'PARS7     ', N'CJUG      PARS7     TERMEXCEP                                                                       ', 105, 277);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1CJUGT  ', N'TERMEXCEP ', N'CJUG_TERMIN         ', N'TERMEXCEP ', N'CJUG      PARS7     TERMEXCEP                                                                       ', 105, 278);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1LEX    ', N'LEMMA     ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 106, 279);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1LEX    ', N'LEXART    ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 106, 280);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1LEXV   ', N'LEMMA     ', N'LEXEMEV             ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 107, 281);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1LEXV   ', N'LEXART    ', N'LEXEMEV             ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 107, 282);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1LEXV   ', N'LEMMA     ', N'LEXEMEV             ', N'LEMMA     ', N'SSLEMMA   LEMMA                                                                                     ', 108, 283);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1LEXV   ', N'SSLEMMA   ', N'LEXEMEV             ', N'SSLEMMA   ', N'SSLEMMA   LEMMA                                                                                     ', 108, 284);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MLEX   ', N'MART      ', N'MLEXEME             ', N'MART      ', N'MLEMMA    MART                                                                                      ', 109, 285);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MLEX   ', N'MLEMMA    ', N'MLEXEME             ', N'MLEMMA    ', N'MLEMMA    MART                                                                                      ', 109, 286);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'MSCJUG    ', N'MSCJUG_TERMIN       ', N'MSCJUG    ', N'MSCJUG    PARS7                                                                                     ', 110, 287);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'PARS7     ', N'MSCJUG_TERMIN       ', N'PARS7     ', N'MSCJUG    PARS7                                                                                     ', 110, 288);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'MSCJUG    ', N'MSCJUG_TERMIN       ', N'MSCJUG    ', N'MSCJUG    PARS7     TERMEXCEP                                                                       ', 111, 289);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'PARS7     ', N'MSCJUG_TERMIN       ', N'PARS7     ', N'MSCJUG    PARS7     TERMEXCEP                                                                       ', 111, 290);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'TERMEXCEP ', N'MSCJUG_TERMIN       ', N'TERMEXCEP ', N'MSCJUG    PARS7     TERMEXCEP                                                                       ', 111, 291);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'MSCJUG    ', N'MSCJUG_TERMIN       ', N'MSCJUG    ', N'MSCJUG    PARSORD   TERMEXCEP                                                                       ', 112, 292);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'PARSORD   ', N'MSCJUG_TERMIN       ', N'PARSORD   ', N'MSCJUG    PARSORD   TERMEXCEP                                                                       ', 112, 293);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSCJUGT', N'TERMEXCEP ', N'MSCJUG_TERMIN       ', N'TERMEXCEP ', N'MSCJUG    PARSORD   TERMEXCEP                                                                       ', 112, 294);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSLXMLX', N'MLXDECL   ', N'MSLXDECL_MLXDECL    ', N'MLXDECL   ', N'MSLXDECL  MLXDECL                                                                                   ', 113, 295);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSLXMLX', N'MSLXDECL  ', N'MSLXDECL_MLXDECL    ', N'MSLXDECL  ', N'MSLXDECL  MLXDECL                                                                                   ', 113, 296);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'MART      ', N'MSMPL               ', N'MART      ', N'MSLEMMA   MART                                                                                      ', 114, 297);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'MSLEMMA   ', N'MSMPL               ', N'MSLEMMA   ', N'MSLEMMA   MART                                                                                      ', 114, 298);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'LXCLASS   ', N'MSMPL               ', N'LXCLASS   ', N'SSLEMMA   MART      LXCLASS   MSTRUNK   MSLXDECL  MSCJUG                                            ', 115, 299);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'MART      ', N'MSMPL               ', N'MART      ', N'SSLEMMA   MART      LXCLASS   MSTRUNK   MSLXDECL  MSCJUG                                            ', 115, 300);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'MSCJUG    ', N'MSMPL               ', N'MSCJUG    ', N'SSLEMMA   MART      LXCLASS   MSTRUNK   MSLXDECL  MSCJUG                                            ', 115, 301);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'MSLXDECL  ', N'MSMPL               ', N'MSLXDECL  ', N'SSLEMMA   MART      LXCLASS   MSTRUNK   MSLXDECL  MSCJUG                                            ', 115, 302);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'MSTRUNK   ', N'MSMPL               ', N'MSTRUNK   ', N'SSLEMMA   MART      LXCLASS   MSTRUNK   MSLXDECL  MSCJUG                                            ', 115, 303);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1MSMPL  ', N'SSLEMMA   ', N'MSMPL               ', N'SSLEMMA   ', N'SSLEMMA   MART      LXCLASS   MSTRUNK   MSLXDECL  MSCJUG                                            ', 115, 304);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSMPL ', N'MSLEMMA   ', N'PPSMPL              ', N'MSLEMMA   ', N'MSLEMMA   PPART                                                                                     ', 116, 305);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSMPL ', N'PPART     ', N'PPSMPL              ', N'PPART     ', N'MSLEMMA   PPART                                                                                     ', 116, 306);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSMPL ', N'MSLEMMA   ', N'PPSMPL              ', N'MSLEMMA   ', N'PPMSLEMMA MSLEMMA                                                                                   ', 117, 307);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSMPL ', N'PPMSLEMMA ', N'PPSMPL              ', N'PPMSLEMMA ', N'PPMSLEMMA MSLEMMA                                                                                   ', 117, 308);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSUB  ', N'MART      ', N'PPMLEXEME           ', N'MART      ', N'MLEMMA    MART      PPART                                                                           ', 118, 309);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSUB  ', N'MLEMMA    ', N'PPMLEXEME           ', N'MLEMMA    ', N'MLEMMA    MART      PPART                                                                           ', 118, 310);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSUB  ', N'PPART     ', N'PPMLEXEME           ', N'PPART     ', N'MLEMMA    MART      PPART                                                                           ', 118, 311);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSUB  ', N'MSLEMMA   ', N'PPMLEXEME           ', N'MSLEMMA   ', N'MSLEMMA   PPMLEMMA                                                                                  ', 119, 312);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PPSUB  ', N'PPMLEMMA  ', N'PPMLEXEME           ', N'PPMLEMMA  ', N'MSLEMMA   PPMLEMMA                                                                                  ', 119, 313);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTC    ', N'MART      ', N'PTCMLEXEME          ', N'MART      ', N'MLEMMA    MART      PTCDOMAIN                                                                       ', 120, 314);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTC    ', N'MLEMMA    ', N'PTCMLEXEME          ', N'MLEMMA    ', N'MLEMMA    MART      PTCDOMAIN                                                                       ', 120, 315);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTC    ', N'PTCDOMAIN ', N'PTCMLEXEME          ', N'PTCDOMAIN ', N'MLEMMA    MART      PTCDOMAIN                                                                       ', 120, 316);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTC    ', N'MLEMMA    ', N'PTCMLEXEME          ', N'MLEMMA    ', N'PTCLEMMA  MLEMMA                                                                                    ', 121, 317);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTC    ', N'PTCMLEMMA ', N'PTCMLEXEME          ', N'PTCMLEMMA ', N'PTCLEMMA  MLEMMA                                                                                    ', 121, 318);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTCSMPL', N'BTYPE     ', N'PTCSMPL             ', N'BTYPE     ', N'PTCMSLEMMABTYPE                                                                                     ', 122, 319);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTCSMPL', N'PTCMSLEMMA', N'PTCSMPL             ', N'PTCMSLEMMA', N'PTCMSLEMMABTYPE                                                                                     ', 122, 320);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTCSMPL', N'CJUG      ', N'PTCSMPL             ', N'CJUG      ', N'PTCMSLEMMACJUG                                                                                      ', 123, 321);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1PTCSMPL', N'PTCMSLEMMA', N'PTCSMPL             ', N'PTCMSLEMMA', N'PTCMSLEMMACJUG                                                                                      ', 123, 322);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SSMPL  ', N'SSART     ', N'SSMPL               ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 124, 323);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SSMPL  ', N'SSLEMMA   ', N'SSMPL               ', N'SSLEMMA   ', N'SSLEMMA   SSART                                                                                     ', 124, 324);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'CASE      ', N'SUBDECL_TERMIN      ', N'CASE      ', N'SUBDECL   NUMB      CASE                                                                            ', 125, 325);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'NUMB      ', N'SUBDECL_TERMIN      ', N'NUMB      ', N'SUBDECL   NUMB      CASE                                                                            ', 125, 326);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'SUBDECL   ', N'SUBDECL_TERMIN      ', N'SUBDECL   ', N'SUBDECL   NUMB      CASE                                                                            ', 125, 327);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'CASE      ', N'SUBDECL_TERMIN      ', N'CASE      ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 126, 328);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'NUMB      ', N'SUBDECL_TERMIN      ', N'NUMB      ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 126, 329);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'SUBDECL   ', N'SUBDECL_TERMIN      ', N'SUBDECL   ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 126, 330);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PARSEDINFL          ', N'UK1SUBDT  ', N'TERMEXCEP ', N'SUBDECL_TERMIN      ', N'TERMEXCEP ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 126, 331);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PCONJUNCT           ', N'UK1PKG    ', N'HDPTR     ', N'PKAIGRP             ', N'HDPTR     ', N'SENP     HDPTR     KAIREP                                                                           ', 127, 332);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PCONJUNCT           ', N'UK1PKG    ', N'KAIREP    ', N'PKAIGRP             ', N'KAIREP    ', N'SENP     HDPTR     KAIREP                                                                           ', 127, 333);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PCONJUNCT           ', N'UK1PKG    ', N'SENP      ', N'PKAIGRP             ', N'SENP      ', N'SENP     HDPTR     KAIREP                                                                           ', 127, 334);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1MLEX   ', N'MART      ', N'MLEXEME             ', N'MART      ', N'MLEMMA    MART                                                                                      ', 128, 335);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1MLEX   ', N'MLEMMA    ', N'MLEXEME             ', N'MLEMMA    ', N'MLEMMA    MART                                                                                      ', 128, 336);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'MART      ', N'PARSEDINFL          ', N'MART      ', N'MLEMMA    MART                                                                                      ', 129, 337);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MLEMMA    ', N'MLEMMA    MART                                                                                      ', 129, 338);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'MART      ', N'PARSEDINFL          ', N'MART      ', N'MWORD     MLEMMA    MART                                                                            ', 130, 339);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MLEMMA    ', N'MWORD     MLEMMA    MART                                                                            ', 130, 340);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'PPMLEMMA  ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     MLEMMA    MART                                                                            ', 130, 341);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'MSLEMMA   ', N'PARSEDINFL          ', N'MSLEMMA   ', N'PPMLEMMA  MSLEMMA                                                                                   ', 131, 342);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'PPMLEMMA  ', N'PARSEDINFL          ', N'PPMLEMMA  ', N'PPMLEMMA  MSLEMMA                                                                                   ', 131, 343);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PPSMPL ', N'MSLEMMA   ', N'PPSMPL              ', N'MSLEMMA   ', N'MSLEMMA   PPART                                                                                     ', 132, 344);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PPSMPL ', N'PPART     ', N'PPSMPL              ', N'PPART     ', N'MSLEMMA   PPART                                                                                     ', 132, 345);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PPSMPL ', N'MSLEMMA   ', N'PPSMPL              ', N'MSLEMMA   ', N'PPMSLEMMA MSLEMMA                                                                                   ', 133, 346);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PPMLEXEME           ', N'UK1PPSMPL ', N'PPMSLEMMA ', N'PPSMPL              ', N'PPMSLEMMA ', N'PPMSLEMMA MSLEMMA                                                                                   ', 133, 347);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PREDPOS_LEM_ADJTYP  ', N'UK1LEX    ', N'LEMMA     ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 134, 348);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PREDPOS_LEM_ADJTYP  ', N'UK1LEX    ', N'LEXART    ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 134, 349);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1MLEX   ', N'MART      ', N'MLEXEME             ', N'MART      ', N'MLEMMA    MART                                                                                      ', 135, 350);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1MLEX   ', N'MLEMMA    ', N'MLEXEME             ', N'MLEMMA    ', N'MLEMMA    MART                                                                                      ', 135, 351);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'MART      ', N'PARSEDINFL          ', N'MART      ', N'MLEMMA    MART                                                                                      ', 136, 352);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MLEMMA    ', N'MLEMMA    MART                                                                                      ', 136, 353);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'MART      ', N'PARSEDINFL          ', N'MART      ', N'MWORD     MLEMMA    MART                                                                            ', 137, 354);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MLEMMA    ', N'MWORD     MLEMMA    MART                                                                            ', 137, 355);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'PTCMLEMMA ', N'PARSEDINFL          ', N'MWORD     ', N'MWORD     MLEMMA    MART                                                                            ', 137, 356);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'MLEMMA    ', N'PARSEDINFL          ', N'MLEMMA    ', N'PTCMLEMMA MLEMMA                                                                                    ', 138, 357);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'PTCMLEMMA ', N'PARSEDINFL          ', N'PTCMLEMMA ', N'PTCMLEMMA MLEMMA                                                                                    ', 138, 358);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PPSUB  ', N'MART      ', N'PPMLEXEME           ', N'MART      ', N'MLEMMA    MART      PPART                                                                           ', 139, 359);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PPSUB  ', N'MLEMMA    ', N'PPMLEXEME           ', N'MLEMMA    ', N'MLEMMA    MART      PPART                                                                           ', 139, 360);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCMLEXEME          ', N'UK1PPSUB  ', N'PPART     ', N'PPMLEXEME           ', N'PPART     ', N'MLEMMA    MART      PPART                                                                           ', 139, 361);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCSMPL             ', N'UK1BTYPDCL', N'BTYPE     ', N'BTYPESUBDECL3G      ', N'BTYPE     ', N'BTYPE     SUBDECL3G                                                                                 ', 140, 362);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCSMPL             ', N'UK1BTYPDCL', N'SUBDECL3G ', N'BTYPESUBDECL3G      ', N'SUBDECL3G ', N'BTYPE     SUBDECL3G                                                                                 ', 140, 363);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCSMPL             ', N'UK1PI     ', N'BTYPE     ', N'PARSEDINFL          ', N'BTYPE     ', N'PTCMSLEMMABTYPE                                                                                     ', 141, 364);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'PTCSMPL             ', N'UK1PI     ', N'PTCMSLEMMA', N'PARSEDINFL          ', N'PTCMSLEMMA', N'PTCMSLEMMABTYPE                                                                                     ', 141, 365);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REFNAM              ', N'UK1LEX    ', N'LEMMA     ', N'LEXEME              ', N'LEMMA     ', N'LEMMA     LEXART                                                                                    ', 142, 366);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REFNAM              ', N'UK1LEX    ', N'LEXART    ', N'LEXEME              ', N'LEXART    ', N'LEMMA     LEXART                                                                                    ', 142, 367);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'ACFPAIR   ', N'ACDFUNC   ', N'ACFPAIR             ', N'ACDFUNC   ', N'ACDFUNC   FPAIR                                                                                     ', 143, 368);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'ACFPAIR   ', N'FPAIR     ', N'ACFPAIR             ', N'FPAIR     ', N'ACDFUNC   FPAIR                                                                                     ', 143, 369);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'ACFPAIR   ', N'ACDFUNC   ', N'ACFPAIR             ', N'ACDFUNC   ', N'ACDFUNC   REPHFUNC                                                                                  ', 144, 370);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'ACFPAIR   ', N'REPHFUNC  ', N'ACFPAIR             ', N'REPHFUNC  ', N'ACDFUNC   REPHFUNC                                                                                  ', 144, 371);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'FPAIR     ', N'DFUNC     ', N'FPAIR               ', N'DFUNC     ', N'DFUNC     REPHFUNC                                                                                  ', 145, 372);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'FPAIR     ', N'REPHFUNC  ', N'FPAIR               ', N'REPHFUNC  ', N'DFUNC     REPHFUNC                                                                                  ', 145, 373);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'HGREL     ', N'ACFPAIR   ', N'HGREL               ', N'ACFPAIR   ', N'GREL      ACFPAIR                                                                                   ', 146, 374);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'REPORT              ', N'HGREL     ', N'GREL      ', N'HGREL               ', N'GREL      ', N'GREL      ACFPAIR                                                                                   ', 146, 375);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'RTREE               ', N'HGREL     ', N'ACFPAIR   ', N'HGREL               ', N'ACFPAIR   ', N'GREL      ACFPAIR                                                                                   ', 147, 376);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'RTREE               ', N'HGREL     ', N'GREL      ', N'HGREL               ', N'GREL      ', N'GREL      ACFPAIR                                                                                   ', 147, 377);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'RTREEOUTLIN         ', N'HGREL     ', N'ACFPAIR   ', N'HGREL               ', N'ACFPAIR   ', N'GREL      ACFPAIR                                                                                   ', 148, 378);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'RTREEOUTLIN         ', N'HGREL     ', N'GREL      ', N'HGREL               ', N'GREL      ', N'GREL      ACFPAIR                                                                                   ', 148, 379);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SGLFKEY             ', N'FKEY1COL  ', N'FILNAM    ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    FK                                                                                        ', 149, 380);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SGLFKEY             ', N'FKEY1COL  ', N'FK        ', N'FKEY1COL            ', N'FK        ', N'FILNAM    FK                                                                                        ', 149, 381);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SGLFKEY             ', N'FKEY1COL  ', N'FILNAM    ', N'FKEY1COL            ', N'FILNAM    ', N'FILNAM    PFILNAM                                                                                   ', 150, 382);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SGLFKEY             ', N'FKEY1COL  ', N'PFILNAM   ', N'FKEY1COL            ', N'PFILNAM   ', N'FILNAM    PFILNAM                                                                                   ', 150, 383);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SSMPL               ', N'UK1PI     ', N'SSART     ', N'PARSEDINFL          ', N'SSART     ', N'SSLEMMA   SSART                                                                                     ', 151, 384);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_CLASSGEND ', N'SUBDECL3GN', N'GEND      ', N'SUBDECL3GN          ', N'GEND      ', N'SUBDECL3G GEND                                                                                      ', 152, 385);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_CLASSGEND ', N'SUBDECL3GN', N'SUBDECL3G ', N'SUBDECL3GN          ', N'SUBDECL3G ', N'SUBDECL3G GEND                                                                                      ', 152, 386);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'SUBDECL3GN', N'GEND      ', N'SUBDECL3GN          ', N'GEND      ', N'SUBDECL3G GEND                                                                                      ', 153, 387);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'SUBDECL3GN', N'SUBDECL3G ', N'SUBDECL3GN          ', N'SUBDECL3G ', N'SUBDECL3G GEND                                                                                      ', 153, 388);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'UK1SUBDT  ', N'CASE      ', N'SUBDECL_TERMIN      ', N'CASE      ', N'SUBDECL   NUMB      CASE                                                                            ', 154, 389);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'UK1SUBDT  ', N'NUMB      ', N'SUBDECL_TERMIN      ', N'NUMB      ', N'SUBDECL   NUMB      CASE                                                                            ', 154, 390);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'UK1SUBDT  ', N'SUBDECL   ', N'SUBDECL_TERMIN      ', N'SUBDECL   ', N'SUBDECL   NUMB      CASE                                                                            ', 154, 391);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'UK1SUBDT  ', N'CASE      ', N'SUBDECL_TERMIN      ', N'CASE      ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 155, 392);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'UK1SUBDT  ', N'NUMB      ', N'SUBDECL_TERMIN      ', N'NUMB      ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 155, 393);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'UK1SUBDT  ', N'SUBDECL   ', N'SUBDECL_TERMIN      ', N'SUBDECL   ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 155, 394);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'SUBDECL3G_TERMIN    ', N'UK1SUBDT  ', N'TERMEXCEP ', N'SUBDECL_TERMIN      ', N'TERMEXCEP ', N'SUBDECL   NUMB      CASE      TERMEXCEP                                                             ', 155, 395);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UK                  ', N'SUBFILNUM ', N'FILNAM    ', N'SUBFILNUM           ', N'FILNAM    ', N'FILNAM    UKWHERE                                                                                   ', 156, 396);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UK                  ', N'SUBFILNUM ', N'UKWHERE   ', N'SUBFILNUM           ', N'UKWHERE   ', N'FILNAM    UKWHERE                                                                                   ', 156, 397);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UKCOLNAM            ', N'FCOLNUM   ', N'COLNAM    ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 157, 398);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UKCOLNAM            ', N'FCOLNUM   ', N'FILNAM    ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 157, 399);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UKCOLNAM            ', N'UK1UK     ', N'FILNAM    ', N'UK                  ', N'FILNAM    ', N'FILNAM    UKNUM                                                                                     ', 158, 400);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UKCOLNAM            ', N'UK1UK     ', N'UKNUM     ', N'UK                  ', N'UKNUM     ', N'FILNAM    UKNUM                                                                                     ', 158, 401);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'USCPAIR             ', N'DUSC      ', N'DFUNC     ', N'DUSC                ', N'DFUNC     ', N'LXCAT     DFUNC                                                                                     ', 159, 402);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'USCPAIR             ', N'DUSC      ', N'LXCAT     ', N'DUSC                ', N'LXCAT     ', N'LXCAT     DFUNC                                                                                     ', 159, 403);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'USCPAIR             ', N'FPAIR     ', N'DFUNC     ', N'FPAIR               ', N'DFUNC     ', N'DFUNC     REPHFUNC                                                                                  ', 160, 404);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'USCPAIR             ', N'FPAIR     ', N'REPHFUNC  ', N'FPAIR               ', N'REPHFUNC  ', N'DFUNC     REPHFUNC                                                                                  ', 160, 405);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'USCPAIR             ', N'HUSC      ', N'HLXCAT    ', N'HUSC                ', N'HLXCAT    ', N'HLXCAT    REPHFUNC                                                                                  ', 161, 406);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'USCPAIR             ', N'HUSC      ', N'REPHFUNC  ', N'HUSC                ', N'REPHFUNC  ', N'HLXCAT    REPHFUNC                                                                                  ', 161, 407);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8OMEGA2          ', N'UTF8      ', N'CD1       ', N'UTF8                ', N'CD1       ', N'CD1       CD2       CD3                                                                             ', 162, 408);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8OMEGA2          ', N'UTF8      ', N'CD2       ', N'UTF8                ', N'CD2       ', N'CD1       CD2       CD3                                                                             ', 162, 409);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8OMEGA2          ', N'UTF8      ', N'CD3       ', N'UTF8                ', N'CD3       ', N'CD1       CD2       CD3                                                                             ', 162, 410);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8OMEGA2          ', N'UTF8      ', N'CR1       ', N'UTF8                ', N'CR1       ', N'CR1       CR2       CR3                                                                             ', 163, 411);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8OMEGA2          ', N'UTF8      ', N'CR2       ', N'UTF8                ', N'CR2       ', N'CR1       CR2       CR3                                                                             ', 163, 412);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8OMEGA2          ', N'UTF8      ', N'CR3       ', N'UTF8                ', N'CR3       ', N'CR1       CR2       CR3                                                                             ', 163, 413);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8P               ', N'UNICODE   ', N'CD1       ', N'UTF8                ', N'CD1       ', N'CD1       CD2       CD3                                                                             ', 164, 414);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8P               ', N'UNICODE   ', N'CD2       ', N'UTF8                ', N'CD2       ', N'CD1       CD2       CD3                                                                             ', 164, 415);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8P               ', N'UNICODE   ', N'CD3       ', N'UTF8                ', N'CD3       ', N'CD1       CD2       CD3                                                                             ', 164, 416);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8P               ', N'UTF8P     ', N'CD1       ', N'UTF8                ', N'CD1       ', N'CD1       CD2       CD3                                                                             ', 165, 417);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8P               ', N'UTF8P     ', N'CD2       ', N'UTF8                ', N'CD2       ', N'CD1       CD2       CD3                                                                             ', 165, 418);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'UTF8P               ', N'UTF8P     ', N'CD3       ', N'UTF8                ', N'CD3       ', N'CD1       CD2       CD3                                                                             ', 165, 419);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'WWREL               ', N'FCOLNUM   ', N'COLNAM    ', N'FCOLNAM             ', N'COLNAM    ', N'FILNAM    COLNAM                                                                                    ', 166, 420);

INSERT INTO [dualfkeym] ([FILNAM], [FK], [COLNAM], [PFILNAM], [PCOLNAM], [UKCOLS], [UK1DUALFK], [PRK12FK]) VALUES (N'WWREL               ', N'FCOLNUM   ', N'FILNAM    ', N'FCOLNAM             ', N'FILNAM    ', N'FILNAM    COLNAM                                                                                    ', 166, 421);

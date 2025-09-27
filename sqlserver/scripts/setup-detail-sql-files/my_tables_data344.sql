INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'1', N'1', N'regular W conjug, thematic in ppart=1,sigmatic ppart=3 except msvstemiw=W1s     ', 7001, 26, N'W', N'T', 1, N'AFANIZW             1E    ', N'aDW                 1A    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'a', N'1', N'alpha contract                                                                  ', 426, 3, N'W', N'T', 2, N'AGALLIAW            1G    ', N'YJLAFAW             1F    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'e', N'1', N'epselon contract                                                                ', 2040, 10, N'W', N'T', 3, N'ADIKEW              1E    ', N'ZwOPOIEW            1G    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'o', N'1', N'omicron contract                                                                ', 132, 2, N'W', N'T', 4, N'ACREIOW             1F    ', N'ZUMOW               1D    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'E', N'1', N'epselon contract with no stem vowel, e.g., ZEW                                  ', 135, 0, N'W', N'T', 5, N'CEW                 1B    ', N'ZEW                 1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'z', N'1', N'alpha contract with no stem vowel ZAW                                           ', 99, 0, N'W', N'T', 6, N'ZAW                 1B    ', N'ZAW                 1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'y', N'1', N'full MI for IJMI to send                                                        ', 36, 0, N'M', N'A', 7, N'IJMI                6A    ', N'IJMI                6A    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'j', N'1', N'full MI epsilon stem (athematic) ppart1                                         ', 47, 0, N'M', N'A', 8, N'TIQJMI              1B    ', N'TIQJMI              1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'd', N'1', N'full MI omicron stem (athematic) ppart1                                         ', 94, 0, N'M', N'A', 9, N'DIDWMI              1B    ', N'DIDWMI              1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N's', N'1', N'full MI alpha stem (athematic) ppart1                                           ', 281, 1, N'M', N'A', 10, N'DUNAMAI             1B    ', N'PIMPRJMI            1B    ', N'cjug=s is for an athematic MI verb in ppart=1,3,4 (ppart=3 is non-sigmatic)
SELECT msvstemiw,msvstemtyp,ppart,voic,count(*),count(distinct mslemma),MIN(mslemma),MAX(mslemma),MAX(mword),MIN(mword) FROM parsedinfl WHERE cjug=''s'' GROUP BY msvstemiw,msvstemtyp,ppart,voic

SELECT msvstemiw,sslemma,mslemma,ppart,voic,sum(cnt),MAX(IIF(cnt=0,SPACE(26),mword)) FROM parsedinfl WHERE cjug=''s'' GROUP BY msvstemiw,sslemma,mslemma,ppart,voic INTO CURSOR cjugs_distrib
');

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'k', N'1', N'MI deponent, no redup, athematic KAQJMAI (athematic)                            ', 89, 0, N'M', N'A', 11, N'KAQJMAI             1B    ', N'KAQJMAI             1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'K', N'1', N'MI deponent, no redup, athematic KEIMAI (athematic)                             ', 87, 0, N'M', N'A', 12, N'KEIMAI              3C    ', N'KEIMAI              3C    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'b', N'1', N'EIMI ppart1                                                                     ', 1129, 1, N'M', N'A', 13, N'EIMI                1D    ', N'EIMI                1D    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'i', N'1', N'MI present stem (EIMI=to go) (athematic)                                        ', 11, 0, N'M', N'A', 14, N'EIMI                3B    ', N'EIMI                3B    ', N'Athenaze # 48 p258');

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'u', N'1', N'NUMI first ppart only (athematic)                                               ', 35, 0, N'M', N'A', 15, N'AGNUMI              1A    ', N'ZWNNUMI             1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'F', N'2', N'regular W conjug, thematic in ppart=2,sigmatic ppart=3 except msvstemiw=W1s     ', 947, 5, N'B', N'T', 16, N'ADIKEW              1E    ', N'ZwOPOIEW            1G    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'L', N'2', N'liquid stem future, like contract                                               ', 158, 1, N'B', N'T', 17, N'AGGELLW             1D    ', N'YALLW               1B    ', N'cjug=L is only for future.
Contract future occurs in liquid stems msvstemiw=W1l, second aorist verbs msvstemiw=W2 (including OLLUMI msvstemiw=N2) and Z-stem verbs (msvstemiw=W1z, particularly when the Z is dropped.
However a few  future mslemmas that are alternatives for Z sslemmas take cjug=L but are coded as msvstemiw=W1u

SELECT a.cjug,b.ppart,a.msvstemiw,COUNT(*),MIN(b.mword+b.mlemma),MAX(b.mword+b.mlemma) FROM parsedinfl a,parsedinfl b WHERE a.mlemma=b.mlemma AND b.cjug=''L'' AND a.mlemml=''L'' GROUP BY a.cjug,b.ppart,a.msvstemiw

sele parsedinfl
BROWSE LAST FOR cjug=''L'' AND msvstemiw=''W1u''
');

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'B', N'2', N'EIMI ppart2                                                                     ', 200, 0, N'M', N'A', 18, N'EIMI                1D    ', N'EIMI                1D    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'3', N'3', N'regular W conjug, thematic in ppart=3,sigmatic ppart=3 except msvstemiw=W1s     ', 4858, 22, N'B', N'A', 19, N'ADIKEW              1E    ', N'ZwOPOIEW            1G    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'2', N'3', N'second aorist conjug, thematic, asigmatic (except EPESON with msvstemiw=W2s)    ', 3350, 6, N'B', N'T', 20, N'AGW                 1A    ', N'TUGCANW             1E    ', N'There are 36 second aorist simplexes
SELECT * from parsedinfl WHERE ppslemml=''L'' AND cjug=''2''
There are 5 relations between second aorest ptrunk and root
1. normally they are the same (26 cases)
2. there are 7 suppletives where they may be the same
3. AGAG is the attic reduplication for AGW
4. ESCON is syncopated with the augment protecting the original initial sigma in ECW
5. EPESON is derived from the second aorist EPESA, not from the root

Aorist ppart3 are divided into 5 kinds by cjug
SELECT ROUND(sum(cnt)/99.43,0),cjug,sum(cnt),MIN(ppmslemma),MAX(ppmslemma) FROM parsedinfl WHERE ppart=''3'' and foreign<>''F''GROUP BY cjug
1. first aorist 52% cjug=1
2. second aorist 39% cjug=2
3. mi verbs with KA 5% cjug=jw
4. ESTJ/EBJ 3% cjug=s
5. direct EGNWN,EDUN 1% cjug=Wx
');

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'W', N'3', N'direct aorist for EGNWN                                                         ', 112, 0, N'W', N'A', 21, N'GINWSKW             1D    ', N'GINWSKW             1D    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'x', N'3', N'direct aorist, no redup, athematic DUNW (athematic)                             ', 1, 0, N'W', N'A', 22, N'DUNW                1B    ', N'DUNW                1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'J', N'3', N'full MI epsilon stem (athematic) ppart3                                         ', 217, 1, N'M', N'A', 23, N'IJMI                6A    ', N'TIQJMI              1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'D', N'3', N'full MI omicron stem (athematic) ppart3                                         ', 256, 0, N'M', N'A', 24, N'DIDWMI              1B    ', N'DIDWMI              1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'S', N'3', N'full MI alpha stem (athematic) ppart3                                           ', 200, 1, N'B', N'A', 25, N'BAINW               1C    ', N'ISTJMI              6A    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'H', N'3', N'Hebrew transliteration ppart3                                                   ', 4, 0, N'H', N'H', 26, N'KOUM                9     ', N'SABACQANI           9     ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'4', N'4', N'regular W conjug, thematic in ppart=4,sigmatic ppart=3 except msvstemiw=W1s     ', 776, 3, N'B', N'A', 27, N'AGAPAW              1E    ', N'USTEREW             6F    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'T', N'4', N'full MI alpha stem (athematic) ppart4                                           ', 40, 0, N'M', N'A', 28, N'ISTJMI              6A    ', N'ISTJMI              6A    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'5', N'5', N'regular W conjug, thematic in ppart=5,sigmatic ppart=3 except msvstemiw=W1s     ', 697, 6, N'B', N'A', 29, N'AGAPAW              1E    ', N'ZWNNUMI             1B    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'6', N'6', N'regular W conjug, thematic in ppart=6,sigmatic ppart=3 except msvstemiw=W1s     ', 1811, 10, N'B', N'A', 30, N'ACREIOW             1F    ', N'ZwOPOIEW            1G    ', NULL);

INSERT INTO [cjug] ([CJUG], [PPART], [CJUGDESCR], [CNT], [PCT], [MIWTYP], [THEMATIC], [ROWORD], [MN_SSLEMMA], [MX_SSLEMMA], [COMMENT]) VALUES (N'h', N'6', N'Hebrew transliteration ppart6                                                   ', 1, 0, N'H', N'H', 31, N'EFFAQA              0     ', N'EFFAQA              0     ', NULL);

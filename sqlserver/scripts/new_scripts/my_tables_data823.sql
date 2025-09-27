INSERT INTO [vmslextyp] ([VMSLEXTYP], [DESCR], [VSSLEXTYP], [CNT], [PCT]) VALUES (N'N', N'normal msmpl: mslemma=sslemma and mslemma has ppart=1 in parsedinfl             ', N'normal ', NULL, NULL);

INSERT INTO [vmslextyp] ([VMSLEXTYP], [DESCR], [VSSLEXTYP], [CNT], [PCT]) VALUES (N'A', N'alternate msmpl: mslemma<>sslemma but mslemma has ppart=1 in parsedinfl         ', N'normal ', NULL, NULL);

INSERT INTO [vmslextyp] ([VMSLEXTYP], [DESCR], [VSSLEXTYP], [CNT], [PCT]) VALUES (N'D', N'dwarf msmpl of a normal ssmpl: mslemma<>sslemma and mslemma has no ppart=1      ', N'normal ', NULL, NULL);

INSERT INTO [vmslextyp] ([VMSLEXTYP], [DESCR], [VSSLEXTYP], [CNT], [PCT]) VALUES (N'O', N'orphan msmpl: mslemma=sslemma but sslemma has no ppart=1                        ', N'orphan ', NULL, NULL);

INSERT INTO [vmslextyp] ([VMSLEXTYP], [DESCR], [VSSLEXTYP], [CNT], [PCT]) VALUES (N'd', N'dwarf orphan msmpl: mslemma<>sslemma and sslemma has no ppart=1                 ', N'orphan ', NULL, NULL);

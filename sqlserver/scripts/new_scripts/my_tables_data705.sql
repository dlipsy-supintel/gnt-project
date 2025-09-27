INSERT INTO [rephfunc] ([REPHFUNC], [REPHFUNCNM], [OSC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'i', N'independent   ', N'I', 1, N'Hfunc.dbf is the master table for head component function.
hfunc=i means that there is no head. 
', 3358, 5);

INSERT INTO [rephfunc] ([REPHFUNC], [REPHFUNCNM], [OSC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'V', N'verbal        ', N'O', 2, NULL, 27562, 37);

INSERT INTO [rephfunc] ([REPHFUNC], [REPHFUNCNM], [OSC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'P', N'prepositional ', N'O', 3, N'as of 26Nov2011, hfunc=P has been extended beyond lxcat=P to include lxcat=B/J.', 10803, 15);

INSERT INTO [rephfunc] ([REPHFUNC], [REPHFUNCNM], [OSC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N's', N'substantival  ', N'S', 4, NULL, 30397, 42);

INSERT INTO [rephfunc] ([REPHFUNC], [REPHFUNCNM], [OSC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'j', N'adjectival    ', N'S', 5, NULL, 425, 1);

INSERT INTO [rephfunc] ([REPHFUNC], [REPHFUNCNM], [OSC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'b', N'adverbial     ', N'S', 6, NULL, 248, 0);

INSERT INTO [rephfunc] ([REPHFUNC], [REPHFUNCNM], [OSC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'c', N'conjunctive   ', N'C', 7, N'The conjunctive head component function is only for conjunctions with dependent AN/EAN.
That is, gnt.hfunc=''c'' only occurs on these words with hclass=C.
SELECT hclass,lstword,count(*) from gnt where hfunc=''c'' GROUP BY hclass,lstword
', 9, 0);

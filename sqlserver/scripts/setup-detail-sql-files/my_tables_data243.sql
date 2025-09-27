INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'i', N'independent   ', 1, NULL);

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'V', N'verbal        ', 2, NULL);

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'P', N'prepositional ', 3, NULL);

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N's', N'substantival  ', 4, NULL);

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'j', N'adjectival    ', 5, NULL);

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'b', N'adverbial     ', 6, NULL);

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'c', N'conjunctive   ', 7, NULL);

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'F', N'fragment      ', 8, N'Not every fragment has hfunc=F, but all words with hfunc=F have a fragment matrix (''FRAG''$head.phras2).
The particular dependent only gets hfunc=F assigned to it by gnt.prg if the hfunc and frel would be invalid.
The grammatical relation of the fragment components is sometimes but not always valid for the grammatical pair.
For example a nonverbal fragment may have a dependent with report=IO, which is invalid because indirect object requires a verbal head.
');

INSERT INTO [xhfunc] ([XHFUNC], [XHFUNCNAM], [ROWORD], [COMMENT]) VALUES (N'x', N'unspecified   ', 9, N'unspecified means any of hfunc=sjVPbc');

INSERT INTO [osc] ([OSC], [OSCNAME], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'I', N'independent ', N'independent words have independent functional categories 

Note that cattyp is a parent with child foreign key in lxcat, hfunc, dfunc. This is a primary focus of GNTGC, to make the use comparisons between lexical and functional category. So the columns are aligned between these three categories. However dfunc and hfunc may have cattyp=independent, but lxcat may not.
Therefore, since cattyp.cnt/pct is distribution for lexical category, not functional category (one column could not be used for all three), the cnt and pct are 0 for independent.
', 1, NULL, NULL);

INSERT INTO [osc] ([OSC], [OSCNAME], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'O', N'organizer   ', N'organizer words (verbs and prepositions) belong to organizer default category

Organizers (lxclass or dfunc or hfunc)=V/P are categories that have no default dfunc.
', 2, 39892, 29);

INSERT INTO [osc] ([OSC], [OSCNAME], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'S', N'standard    ', N'standard lexical categories have the standard default functional category   

Standard categories. Ones that can be head or dependent (dfunc=SJB, hfunc=sjb)
', 3, 80082, 58);

INSERT INTO [osc] ([OSC], [OSCNAME], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'C', N'conjunctive ', N'conjunctions belong to the conjunctive default category  
', 4, 19017, 14);

INSERT INTO [osc] ([OSC], [OSCNAME], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'T', N'terminal    ', N'the word has no internal head component function because it is terminal  

OSC is attribute of dfunc,lxclass,nomclass,rephfunc an usccatr5
However, osc=T is only a value for USCATTR5_SYNOPSIS
	because a terminal word with dfunc=B has dfunc.osc=B but USCCATR5_sYLOPSIS.osc=T
The 3 different ancestral lines of GNT returen 2 different values.


SELECT osc,COUNT(*) FROM dfunc GROUP BY osc
*standard/conjunctive
SELECT osc,COUNT(*) FROM lxcat GROUP BY osc
*OSC but not I/T
SELECT osc,COUNT(*) FROM nomclass GROUP BY osc
*OSC but not I/T
SELECT osc,COUNT(*) FROM rephfunc GROUP BY osc
*IOSC, not T
SELECT osc,COUNT(*) FROM USCATTR5_SYNOPSIS GROUP BY osc
', 5, NULL, NULL);

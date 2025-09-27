INSERT INTO [tocmenu] ([TOCMENU], [TOCMENUNUM]) VALUES (N'GNTGC navigation key main menu

Display GNTGC Main Menu (TOCmenu) (with navigation keys).....ALT-1
Display GNTGC TOC.....ALT-2
Display GNT sequential Sentence-Verse Menu.....ALT-3
Display GNT sequential sentence (from sentence menu).....ALT-3
Display picklist for TOC attribute track mode CTRL-F1

TOC navigation
	cursor down (same indent level)within the head block.....F1
	cursor up (same indentlevel) within the head block.....F2
	cursor down-right to the first dependent entry.....F3
	cursor up-left to the head(parent) entry.....F4

TOC set select block and indent restriction 
	set select block in tocstat.dbf.....F5
	clear select block and indent restriction in tocstat.dbf.....F6
	set indent restriction in tocstat.dbf.....F7

*TOC find
	display input dialog box for find strings in tocoutlin.....F8
	display hit list of TOC entries that match the find string.....F9
	
Display list of GNT verses containing the occurrences of the gramtag for the TOC entry (from TOC).....F10
	display the selected sentence selected in the gramtag verse picklist  and point to gramtag head (from the verse picklist).....F11 

**************
Sequence
	from					Fkey		curmode	win/men
3	anywhere				ALT-2		2		TOC w1		also shows tocpath
							navigat.e.g.F1		TOC w1
							CTRL-F1	3		attr-pickl m3
							CTRL-F1	3		TOC w4

ALT-3	ALT-4	SHIFT-F1
	1		9		9
verse	GNT		GNT
menu1 seq		next
							
ALT-2,	(CTRL-F1,	CTRL-F2),	F10,	F11,	SHIFT-F1 	(set TOC to a particular attribute value(occurrence) and look at all examples sequentially
	2	3			8			6		7			7
TOC	ATTR		TOC		Vers	GNT		GNT
		menu		attr mod	menu	attr/gramtag	next
(Note that GNT in gramtag-mode can be done with or without TOC attribute tracking mode. the two are independent)							
							
1	seq-sen-m2			ALT-3		1		
	
	1 TOC 	 (from anywhere) (ALT-2/F6)	[into curmode=2] 
GNT navigation
	SHIFT-F1 next sentence (either in sequential mode or in gramtag mode=attribute tracking mode)
		sequence=CTRL-F1,CTRL-F1,F10,F11,SHIFT-F1
Main browse windows
	1 TOC 												(from anywhere) (ALT-2/F6)	[into curmode=2] {nextkey=CTRL-F1, F1-F5,F7} sequence3=ALT-2,navigation e.g. F1
	2 GNT-sequential-sentence-plain 				(from menu2) 	(ALT-3)		[into curmode=1] {nextkey=ALT-3) sequence1=ALT-3,ALT-3,SHIFT-F1
	3 GNT-sentence-with-gramtag-head pointer (from menu 7) (F11)     		[into curmode=6] {nextkey=SHIFT-F1} sequence2=CTRL-F1,CTRL-F1,F10,F11,SHIFT-F1
	4 TOC found list 									(From find dialog menu 4) (F9) [into curmode=5] {nextkey=navigate, F6, CTRL-F1} seqence4=F8,F9,F10
Menu-picklist-dialogue box
	1 GNTGC Main Menue 							(from anywere)(ALT-1)    		[any curmode, does not change] {nextkey=any}
	2 Sequential-sentence-verse-picklist 			(from anywhere) (ALT-3)     	[into curmode=1] {nextkey=ALT-3=window2} sequence1=ALT-3,ALT-3,SHIFT-F1
	3 Attribute picklist 									(from anywhere) (CTRL-F1)   [curmode=3] {nextkey=CTRL-F1=back to TOC} sequence2=CTRL-F1,CTRL-F1,F10,F11,SHIFT-F1
	4 Find dialogue box for TOC 						(from anywhere) (F8)     		[into curmode=4] {nextkey=F9=TOC-found} seqence4=F8,F9,F10
	5 gramtag-verse picklist 						(from TOC) (F10)     			[into curmode=6] {nextkey=F11=window3} sequence2=CTRL-F1,CTRL-F1,F10,F11,SHIFT-F1
', 1);

INSERT INTO [multisubcoldef] ([DESCR], [COMMENT], [PRK1MSCD]) VALUES (N'second aorist/future passive ppart6                                             ', N'Sql to identify second aorist passives
SELECT mscjug,mlemma,ppmlemma,mword,tens from parsedinfl WHERE ppart=''6'' AND pplemml=''L'' AND NOT ''Q''$ppmlemma ORDER BY mscjug,mlemma,ppmlemma,mword,tens

*52
Second aorist passives lack the characteristic theta. They frequently have the ablaut.
Note that for conjugations, GNTGC does not have cjug=2 for ppart=6 (the way it has cjug=2 for ppart=3. The reason is that cjug is primarily a ptrunk variant. The only reason conjugational difference from first aorists is in the singular second person imerative JQI instead of JTI. That difference by itself could warrent a separate conjugation. Most second conjugations (secjug) per mlexeme occur in ppart=3 or sometimes in 2, rarely in 4 and never in 1 or 5. Accordingly, GNTGC has a simplified system of lexeme conjugations (MSCJUG) which is based only on the cjug of the first three ppart. Making cjug for ppart 6 would spoil that simplicity and considerably multiply the number of mscjug.
Option 1: make a separate cjug=2 for ppart=6 (future and aorist passive). make a 6-byte mscjug.
Advantage: coding a well-known morphological fact is valuable and interesting, and the process would alow the three occurrences of termin=JQI to be normalized with one termin per cjug-pars7 (currently it is a rare standard exception with termexcep=A). The 6-byte mscjug might be necessary anyway for another reason involving the variation in ppart4 for ISTJMI (and normalization of the variation)


Disadvantages:  surprisingly it would greatly complicate the mscjug system. First it would mix in trunk variants with the conjugation, a conceptual muddying of the conjugation water with the ptrunk system which has almost nothing in common (except the three JQI). Next the cjug=L would also occur with the cjug=2 (because L refers to termin and 2 refers to trunk) and a new cjug besides 2 would need to be invented to represent when both occurred.  This would be a very obscure concept to explain in the CJUG list. This would splinter the mscjug adding at least 7 more to the existing 27. This would weaken the frequency pool per mscjug and reduce the number of termin per mscjug. The 3-byte mscjug code would need to be scrapped and the 6-byte code would need to be adopted. The 3-byte system is virtually human-size because ppart2 only has one variant and the ppart=1/3 are familiar to Greek morphology students. The 6-byte system is virtually bewildering because it make it appear that there an overwhelming set of possibilities.


Option 2: the present option. keep the three byte mscjug 
Advantages and disadvantages are just the opposite.
This option could involve inventing a separate secppart6 (second aorist-future passive) column to help make the info explicit.
It is somewhat reasonable to separate the trunk classificaion attribute from cjug, the termin classification attribute
	since they are separate except the very rare JQI occurrence.
	
', 1);

INSERT INTO [multisubcoldef] ([DESCR], [COMMENT], [PRK1MSCD]) VALUES (N'mlexeme ppart                                                                   ', N'All simplexes are present except for 3 perfect ones (OIDA, EOIKA, EIWQA) and the Hebrew verbs.
SELECT sslemma,ppart FROM parsedinfl WHERE sslemml=''L'' AND ppart>''1''


SELECT mslemma,ppart FROM parsedinfl WHERE mslemml=''L'' AND ppart>''1'' AND NOT foreign=''F''
SELECT ppart,count(*) FROM parsedinfl WHERE mslemml=''L'' AND ppart>''1'' AND NOT foreign=''F'' GROUP BY ppart


', 2);

INSERT INTO [multisubcoldef] ([DESCR], [COMMENT], [PRK1MSCD]) VALUES (N'structure type hfunc-dfunc/acdfunc-lxcat-dhcfunc-nhcfunc (5 use comparison)     ', N'hfunc-dfunc/acdfunc-lxcat-dhcfunc-nhcfunc', 3);

INSERT INTO [rel2] ([REL2], [DESCRD], [COMMENT], [DESCRH], [CNSTNUM], [REGENSQL]) VALUES (7, N'section headword (a subset of hierpair)                                         ', N'recnum has fclass=V or phras2=IFRAG (independent fragment with no higher verb).
subrecnum are all the words in the section.

recnum is the sole highest ranking member of the section (min(rank)).
The section is a semistructure (the top of a verbal unit down to but not including any other verb).
(there is one selfjoin in each section where recnum=subrecnum) 
(the section number is not given. it shifts each run of everse2.prg)
At this point 12Mar10 it rel2=7 is not automaintained,
	although such a routine whould be entered in everse.prg.

sectrn,recnum2,recnum3 are all sequential record numbers for the section.
sectrn is ungapped, continuous, sequential in original word order, starting with 1.

sect-sectrn is a UK/PK for all words in completed periods in the NT (gcvers5.cmplsen=1 and class>'' '')

SELECT h.recnum,h.subrecnum from gcvers5 a,gcvers5 b,hierpair h WHERE a.recnum=h.recnum AND b.recnum=h.subrecnum AND a.sect=b.sect AND  (a.fclass=''V'' OR a.suptr=0) into cursor rel7
40852

Although hierpair seems intuitive, it is actually for the unit, not the section. hierpair is irrelevant for the section.
SELECT a.recnum,b.recnum as subrecnum FROM gcvers5 a,gcvers5 b WHERE a.sect=b.sect AND a.cmplsen=1 AND a.class>'' '' AND b.class>'' '' AND (a.fclass=''V'' OR a.suptr=0) INTO CURSOR temp1
40852
', N'section headowrd                                                                ', NULL, N'SELECT 007 as rel2,a.recnum,b.recnum as subrecnum FROM gcvers5 a,gcvers5 b WHERE a.sect=b.sect AND a.cmplsen=1 AND a.class>'' '' AND b.class>'' '' AND (a.fclass=''V'' OR a.suptr=0) INTO DBF TEMPDBF1');

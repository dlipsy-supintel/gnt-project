INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'N', N'U', N'U', NULL, N'unaccented elided nonclitic article T'', conjunction K'', prepositions like AF''   ', NULL, 6, 24, 1363);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'P', N'P', N'P', NULL, N'unaccented proclitic                                                            ', N'clitics.clitic=P means that this stword is a potential proclitic.
', 5, 25, 13129);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'P', N'P', N'p', 1, N'oxytone proclitic                                                               ', NULL, 4, 11, 123);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'N', N'T', N'T', 1, N'accented elided TOUT''                                                           ', NULL, 7, 1, 17);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'N', N'N', N'N', 1, N'nonclitic with 1 accent                                                         ', N'gnt.clitic=N means that the gnt.stword is not in clitics.dbf and thus not even a potential clitic,
	or that even though it is potential, it is not actual on this occurrence.
clitic=N does not occur in clitics.dbf
', 9, 28754, 118689);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'N', N'N', N'2', 2, N'nonclitic with second  (throwback) accent                                       ', NULL, 8, 614, 1099);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'N', N'H', N'H', NULL, N'unaccented  Hebrew nonclitic word                                               ', N'iacctyp=H means this inflection is a Hebrew transliteration with no accent.. It may be a mlemma or just an inflection
ABBA, ELWI, JLI, LEMA only occur as uninflected mlemma
EFFAQA KOUM, SABACQANI, only appear as uninflected finite verbs
GABBAQA only occurs as an unaccented derived inflection from a putative uninflected mlemma
RABBOUNI appears both as an accented mlemma and an unaccented Hebrew derived inflection. The mlemma has iacctyp=N
GOLGOQA appears as an accented mlemma and as both accented and unaccented derived inflection. 
SELECT iacctyp,lemml,mlemml,class,cacctyp,* FROM tempdbf1 WHERE iacctyp=''H'' OR mlemma in (SELECT mlemma FROM tempdbf1 WHERE iacctyp=''H'')
The only 2 derived accented inflectinos RABOUNI,GOLGOQA have qdaccrul=5 and accrul=67
	but all the others have accrul=98 or 99 except accented lemma=25,26 ', 10, 13, 17);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'M', N'M', N'I', 1, N'unenclitic (perispomenon SOU or paroxytone ESTIN)                               ', N'These 2 semienclitics (perispomenon SOU and paroxytone ESTIN inflections) share the same morphological standard inflection (mstword, pars7) as enclitic lexemes, but are not enclitic, but have their distinct ntword/mword inflections. They are the only 2 of the 18 enclitic mstword inflections that are partly enclitic and partly non-enclitic emphatic semienclitic.  Although clitics.dbf has mstword as UK (along with the unaccented standard enclitic ENWORD) theoretically it could be organized by the various NTWORD that are enclitic or semienclitic (emphatic) as such
SELECT a.lxclass,a.lemma,a.word,a.ntword,a.pars7,a.clitico,COUNT(*),enword FROM gnt a,parsedinfl p,clitics c WHERE c.mstword=p.mstword AND a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND a.clitico$''EI'' GROUP BY a.lxclass,a.lemma,a.word,a.ntword,a.pars7,a.clitico,enword
', 1, 3, 213);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'M', N'M', N'e', 1, N'accented enclitic                                                               ', NULL, 2, 59, 544);

INSERT INTO [iacctyp] ([CLITICTYPE], [IPACCTYP], [IACCTYP], [ACCENTED], [DESCR], [COMMENT], [ROWORD], [INFLCNT], [CNT]) VALUES (N'M', N'M', N'E', NULL, N'unaccented enclitic                                                             ', N'
A. Accent created on the enclitic [accrul 91]
	1. The following enclitic causes the enclitic to become oxytone accute.[accrul=91, accrul2=1]
	2. Paroxytone  words cause the following dissyllabic enclitic to have an ultima accent. [accrul=93]
	3. punctuation causes following following enclitic to have the ultima accent, or ESTIN to become paroxytone. [accrul=92]
	4. OUK ,TOUT, KAI, EI, AL cause the following enclitic to have the ultima accent, or ESTIN to become paroxytone. [accrul=94]
	5. Alexandrian editors also cause these accents on clitics, usually to signal emphasis or existence. [accrul=95]
B. Accent created on the proclitic [accrul]
	The following enclitic causes the proclitic to become oxytone accute. [accrul=91,accrul2=1]
C. Second accent created on the nonclitic [accrul2=9]
	The following enclitic causes the previous proparoxytone and properispomenon to have a second, acute accent on the ultima.
D. Oxytone accent determination (acute/grave) [accrul2]
	1. Unaccented enclitic or clitic accented by rule 1 cause the previous oxytone nonclitic to be accute [accrul2=2]
	2. Punctuation causes the previous oxytone enclitic or nonclitic to be acute [accrul2=3]
	3. indeffinite oxytone TIS gets accute [accrul=4]
	3. Otherwise (if not followed by one of these three things) the oxytone nonclitic or clitic is grave [accrul2=5]
Notice that in A1, B, C, D1 the enclitic makes the previous word accute.
But this previous accute-making power of the enclitic is disabled by rule A3,A4.
Notice that if any inflection of a parsing factor of a lemma is enclitic/proclitic, all inflections of that parsing factor are enclitic/proclitic (clitic=Ee/Pp),
	except that when ESTIN becomes paroxytone, it is considered not enclitic (clitic=I)


A1 EaE						E accent created		E cause accute oxytone
A2 NEa	N cause			E accent created
A3 .Ea		N cause			E accent created	
A4 NEa	punct cause		E accent created
A5 AEa		editor cause		E accent created
B PaE							P accent created		E cause acute oxytone
C 								N2 accent created		E cause acute	 oxytone		
D1								N oxytone->acute		unaccented E or E from rule 1, but not E from rule A3/A4
D2								N/E oxytone->acute	punct cause (the E became oxytone thru rule A2,A3,A5)
D3								N/E oxytone->grave


The three accent-creating powers of a clitic are
1. cause the previous oxytone to be accute
2. cause the previous proparoxytone/properispomenon to have a second, acute accent on the ultima
3. cause the ultima accent (oxytone/perispomenon) on the clitic, if the prevous word is paroxytone and enclitic is disyllabic



When the 

clitics.clitic=E means that this stword is a potential enclitic.
', 3, 39, 3797);

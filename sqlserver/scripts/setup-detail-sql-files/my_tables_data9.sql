INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (30, N'R', N'regressive inflection, derived accent shifts 1 left of lexeme accent syllable   ', N'I', -1, NULL, N'R', 16, 0, NULL, 14);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (26, N'Q', N'fixed inflection keeps accent on the lexeme accent syllable                     ', N'I', 0, True, N'2', 6687, 60, N'Fully retentive means that the derived inflection retains the inflection of the lexeme.
SELECT * FROM tempdbf1 WHERE accsylshft$''=e'' AND accsyl<>laccsyl
*0
Note that although accsyl (accent syllable) exists in the name of the accsylshft attribute, the underlying conditions/attributes of "fully retentive" (accsyl and laccsyl) themselves are not preserved in the GC system (although they could be kept in parsedinfl.dbf.

retentiv is normalized up from parsedinfl to accrul because each parsedinfl.accrul is either all retentive or all non-retentive
', 1);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (27, N'e', N'elided inflection, the final syllable of TOUTO                                  ', N'L', 0, True, N'R', 1, 0, NULL, 6);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (29, N'J', N'jump inflection accents the added syllable, shifts it right 1 syllable          ', N'X', 1, NULL, N'N', 108, 1, NULL, 10);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (28, N'P', N'progressive inflection shifts the accent 1 right of recessive                   ', N'I', 1, NULL, N'N', 73, 1, N'SELECT cacctyp,addsyl,reces,shift,COUNT(*) FROM tempdbf1 WHERE accsylshf2$''Pp'' GROUP BY cacctyp,addsyl,reces,shift
There are 2 kinds of progressive inflections
1. no added syllable, accent shifts to the ultima, not recessive
2. added syllabl, accent shifts to penult, not recessive

SELECT a.accrul0,a.accrule,e.descr,t.isosyl,prmitv,MIN(case),max(case),COUNT(distinct case),COUNT(*),MIN(accsylshft),MAX(accsylshft) FROM tempdbf1 t,accrul a,accrule e WHERE a.accrule=e.accrule AND a.accrul=t.accrul AND accsylshft$''Pp'' GROUP BY a.accrul0,a.accrule,e.descr,t.isosyl,prmitv
All progressives are isosyllabic gen-dat non-quantitative
', 8);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (27, N'S', N'shift  lemma accent  right 1 syl to derive infl accent syl, adds syl            ', N'X', 1, True, N'R', 322, 3, N'Retentive means that the derived accent syllyble is the same as the lexeme accent syllable or the accent shifts 1/2 syllables to the right but remains recessive. The retentive inflection follows the quantity rules of derivation
', 4);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (28, N'p', N'double progressive inflection shifts the accent 2 right of recessive            ', N'I', 2, NULL, N'N', 8, 0, NULL, 9);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (27, N's', N'double shift 2 right from lemma accent syl to derived infl accent syl, adds syl ', N'X', 2, True, N'R', 19, 0, NULL, 5);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (28, N'G', N'gen-dat perispomenon substituion inflection keeps accent on lexeme accent sylabl', N'I', 0, True, N'2', 696, 6, NULL, 7);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (29, N'j', N'double jump inflection accents the added syllable, shifts it right 2 syllables  ', N'X', 2, NULL, N'N', 1, 0, NULL, 11);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (31, N'H', N'Hebrew oxytone add syllable (looks like jump)                                   ', N'X', 1, NULL, N'N', 2, 0, NULL, 16);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (31, N'I', N'primitiv, imitation from PATERA, odd, shifts 1 right not to ult and not retentiv', N'X', 1, NULL, N'N', 5, 0, N'SELECT * FROM tempdbf1 WHERE shift=1 AND NOT retent AND accsyl<sylcnt
*5
SELECT * FROM tempdbf1 WHERE prmitv=''N'' AND accsyl<sylcnt AND NOT reces AND NOT retent
*5
SELECT * FROM tempdbf1 WHERE accsyl<sylcnt AND NOT reces AND NOT retent AND accrul00=5
*5', 15);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (26, N'D', N'displacement accent: isosyllabic, shifts accent right 1 syllable to retent      ', N'I', 1, True, N'R', 1137, 10, NULL, 2);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (27, N'T', N'persistent inflection adds syllable, keeps accent on the lexeme accent syllable ', N'X', 0, True, N'2', 2028, 18, NULL, 3);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (30, N'F', N'nom_acc perispomenon substituion inflection keeps accent on lexeme accent sylabl', N'I', 0, True, N'2', 73, 1, NULL, 12);

INSERT INTO [accsylshft] ([ACCCAT], [ACCSYLSHFT], [DESCR], [ISOSYL], [SHIFT], [RETENT], [RECES2], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (30, N'C', N'declensional compound accent violates accent pattern rules                      ', N'I', 0, True, N'2', 2, 1, NULL, 13);

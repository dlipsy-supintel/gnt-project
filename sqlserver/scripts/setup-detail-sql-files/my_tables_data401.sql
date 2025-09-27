INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'1', N'1st decl: AGAPJ, ERGATJS, ALJQEIA (non-noun:212)                                                    ', 12888, 1161, 1, 21, NULL);

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'2', N'2nd decl: OURANOS, DENDRON (non-noun: 222)                                                          ', 30347, 1761, 2, 50, NULL);

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'O', N'3rd decl with gen OS: SOLOMWN, PNEUMA, GUNJ                                                         ', 9617, 1172, 3, 15, N'The  termin of masculine-feminine accusative singular of the regular third declension with closed stem is A (895,242  out 938,259 of 938,259).
The open stem termin is N (42,16) (KLEIDA,KLEIN exceptionally crosses over and has both, as with syncopated KLEIS)
(although I suspect that this is from alternate root KLEI, not KLEID.
SELECT lexart,class,subdecl,termin,gend,* FROM tempdbf1 WHERE subdecl=''O'' AND numb=''S'' AND case=''A'' ORDER BY subdecl
This is the difference between subdecl=OM and OU and ON (for neuter)

SELECT SUM(cnt),COUNT(*) FROM parsedinfl WHERE decl=''O'' AND gend$''MF'' AND numb+case=''SA''
SELECT SUM(cnt),COUNT(*),MIN(mword),MAX(mword) FROM parsedinfl WHERE decl=''O'' AND gend$''MF'' AND numb+case=''SA'' AND ''A ''$LEFT(mword,20)
SELECT SUM(cnt),COUNT(*),MIN(mword),MAX(mword) FROM parsedinfl WHERE decl=''O'' AND gend$''MF'' AND numb+case=''SA'' AND ''N ''$LEFT(mword,20)
MEIZW and ELASSW are syncopated. ONA->W
The neuter follows the masculine nominative for adjectives/participles but WN->ON.');

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'W', N'3rd decl with gen EWS: GENESIS, BASILEUS                                                            ', 1707, 210, 4, 3, NULL);

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'U', N'3rd decl with gen OUS: MEROS, OROS, MELOS                                                           ', 916, 124, 5, 1, NULL);

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'N', N'names, IJSOUS, SATANAS, MWUSJS, LEUI, APOLLWS                                                       ', 1207, 44, 6, 2, NULL);

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'P', N'personal pronoun: EGW, SU, JMEIS, UMEIS                                                             ', 2994, 7, 7, 7, NULL);

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'I', N'uninflected: DAUID, IAKWB, ABRAAM (may or may not be inflected)                                     ', 762, 150, 8, 1, NULL);

INSERT INTO [decl] ([DECL], [DDESCR], [CNT], [CNT_MLEMMA], [ROWORD], [PCT], [COMMENT]) VALUES (N'H', N'Hebrew declension with plural IM becomming Greek IN (CAROUBIN)                                      ', 1, 1, 9, 0, N'There is a real question whether Hebrew is actually a declension because there is no termin variant in the GNT (but there is in the LXX and in the parsed inflection lexicon)
SELECT decl,MIN(mword),MAX(mword),COUNT(distinct termin) FROM parsedinfl WHERE case>'' '' AND decl<>''I'' GROUP BY decl
The only lexeme in the declension is CEROUB-CEROUBIN.
But H is the ONLY "declension" that has no case distinctions (no termin variation resulting from case variation).
SELECT decl,MIN(mword),MAX(mword) FROM parsedinfl WHERE case>'' '' AND decl<>''I'' GROUP BY decl HAVING COUNT(distinct case)=1
SELECT decl,MIN(mword),MAX(mword) FROM parsedinfl WHERE case>'' '' GROUP BY decl HAVING COUNT(distinct case)=1

Consider the plural indeclinable word SABAWQ (which also, by the way, has a singular Hebrew lemma SABA(glottal stop).
Bauer gives plural SABAWQ as the indeclinable lemma but CEROUB is the declinable lemma
(These are the only 2 plural indeclinables, other than the neuter Sodom and Gomorrah (which are singular in English).
The reason for this inconsistent lemma treatment by Bauer is that the LXX has both singular and plural CEROUB, but only plural SABAWQ.
And the reason for  this peculiarity is that whenever the LXX translators encountered the singular Hebrew SABA-alif, the TRANSLATED it into Greek, but they TRANSLITERATED the PHRASE Lord of Hoasts (SABAWQ).
It is a count noun matter. Hebrew does happen to have the singular form ');

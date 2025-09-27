INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'somegrp=0                                                        ', N'phras2=CNTR,MEN,CLAS are not used                                               ', 1, 2, 1, 158, 1);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'somegrp=0                                                        ', N'no new mengrp. set of mengrp>0 is proper subset of somegrp>0                    ', 1, 2, 2, 158, 2);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'a.phras2=CNTRA/CLASA/CNTRI/CNTRO/CLASO&b.phras2=MEN/MENG         ', N'pair is physically adjacent and MEN comes second (gntnum2)                      ', 2, 3, 1, 159, 3);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=CNTRA/CLASA (focus word is article as non-article)        ', N'class=A                                                                         ', 2, 4, 1, 160, 4);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=CNTRA/CLASA (focus word is article as non-article)        ', N'report.upfunc=S (substantive article)                                           ', 2, 4, 2, 160, 5);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'class=A and report.upfunc=S                                      ', N'phras2=CNTRA/CLASA  (if and only if relation with substantive article)          ', 4, 1, 1, 160, 6);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=CNTRO/CLASO (relative pronoun as non rel pronoun)         ', N'lemprofil=OS (see converse)                                                     ', 2, 5, 1, 161, 7);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=CNTRO/CLASO (relative pronoun as non rel pronoun)         ', N'report.upfunc=S                                                                 ', 2, 5, 2, 161, 8);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'lemprofil=OS (relative pronoun,  all, comprehensive disposit     ', N'phras2=RP/RPP/RPS (relative) or phras2=CLASO/CNTRO/DET (=AUTO/TIS nonsubord     ', 4, 2, 1, 165, 9);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=''MEN ''                                                    ', N'lemprofil=MEN/DE                                                                ', 2, 7, 1, 162, 10);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=CNTRI                                                     ', N'lemprofil=ALLOS/TIS/ETEROS                                                      ', 2, 6, 1, 162, 11);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=MENG (a substantive article followed by a genitive)       ', N'case=G                                                                          ', 2, 8, 1, 163, 12);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'phras2=MENG paired with a.phras2=CLASA                           ', N'a.gend+case+numb<>b.gend+case+numb                                              ', 2, 8, 2, 163, 13);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'mengrp>0 (contrast)                                              ', N'more than one somegrp in the mengrp                                             ', 3, 1, 1, 164, 14);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'mengrp>0 (contrast)                                              ', N'exactly one lemprofil=MEN in the mengrp                                         ', 3, 1, 2, 164, 15);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'mengrp>0 and lemprofil=MEN                                       ', N'gntnum=mengrp                                                                   ', 3, 2, 1, 164, 16);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (1, N'mengrp>0 and lemprofil=MEN                                       ', N'this is the earliest word in the mengrp with phras2=MEN                         ', 3, 2, 2, 164, 17);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'vt=e/n  (link verb completeness req)                             ', N'has (predicate) dependents besides report=SUBJ                                  ', 1, 3, 1, 166, 18);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'report=SUBJ of sgl personal verb (pers+numb=1S/2S)               ', N'lemprofil=EGW,SU,OS,AUTOS,TIS (restricted to a few pronouns)                    ', 1, 2, 1, 167, 19);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'report=SUBJ of personal verb (pers+numb=1S,2S,1P,2P)             ', N'gend=M if it has gend (cannot be neuter)                                        ', 1, 2, 3, 168, 20);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'a.report=DO, a.hdptr=b.hdptr                                     ', N'b.report<>DD (a verb may not have both DD and DO                                ', 2, 1, 1, 47, 21);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'report=DO/DOP&(kaigrp=0 or kaigrp=gntnum) &phras2<>PLEON         ', N'verb may not have 2 DO (excpt same kaigrp or phras2=PLEON)                      ', 2, 1, 2, 48, 22);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'vt=e/n (link verb)                                               ', N'may not have report=DO                                                          ', 2, 1, 3, 56, 23);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'report=IO&(kaigrp=0 or kaigrp=gntnum)                            ', N'verb may not have 2 IO (except with same kaigrp)                                ', 3, 1, 1, 169, 24);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'any verb (class=fpn)                                             ', N'may not have infin report=COMPI and report=DO both                              ', 2, 1, 4, 170, 25);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (4, N'report=COMPN & report=NCONJ (WSTE/PRIN with infin)               ', N'must be paired (cannot have one without the other)                              ', 1, 1, 1, 171, 26);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (5, N'any given head word                                              ', N'limited to max 1 subord with report=GEN/POPRO (except phras2=PLEON)             ', 1, 1, 1, 173, 27);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (9, N'unit=DCLAU & report=DCONJ                                        ', N'must be paired (cannot have one without the other)                              ', 1, 1, 4, 150, 28);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'report=ICLAU                                                     ', N'unit=ICLAU & hdptr=0                                                            ', 1, 1, 1, 174, 29);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (7, N'a.phras2=RPx/QPx (relativ/interrog) or a.report=QCONJ            ', N'b.unit=RCLAU/QCLAU in layer via a.rptr=b.gntnum                                 ', 1, 1, 1, 175, 30);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (7, N'a.unit=RCLAU/QCLAU (relative/interrog clause def by pronoun      ', N'b.phras2=RPx/QPx (relativ/interrog) or b.report=QCONJ via a.rptr=b.re           ', 1, 1, 2, 176, 31);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (7, N'a.unit=RCLAU/QCLAU, a.upfunc=S (indef rel clau) a.rptr=b.recnu   ', N'b.antpt=1 (indefinite rel pro) (except b.report=J adjectival)                   ', 1, 1, 3, 177, 32);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (7, N'a.unit=RCLAU/QCLAU, a.upfunc=J (adj rel clau) a.rptr=b.gntnum    ', N'b.hdptr=a.hdptr(antecedent of rel pro = superior of RCLAU/QCLAU)                ', 1, 1, 4, 178, 33);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'phras2=PLEON                                                     ', N'class=O,report$''DO,IO'',word paired w. non-PLEON sam report/sup                  ', 2, 1, 5, 180, 34);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (5, N'phras2=PLEON                                                     ', N'class=O,report$''POPRO,GEN'',word paired w. non-PLEON sam report/sup              ', 1, 1, 2, 180, 35);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'r.unit<>''*'' and a.report=r.report and a.hdptr=b.report           ', N'r.unit=b.unit  (some reports require specific superior unit=unit)               ', 1, 1, 1, 179, 36);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (9, N'clause (finite verb)                                             ', N'at most 1 ICONJ,DCONJ,QCONJ                                                     ', 1, 1, 1, 181, 37);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (9, N'report=ICONJ,DCONJ,QCONJ,NCONJ                                   ', N'superior unit=ICLAU,DCLAU,RCLAU,QCLAU,COMPN                                     ', 1, 1, 2, 179, 38);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (9, N'any given lemprofil over all the words                           ', N'at most 1 report(ICONJ,DCONJ,QCONJ)                                             ', 1, 1, 3, 149, 39);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'gnt.phras2                                                       ', N'must be in report.report where phrasrep=2                                       ', 1, 1, 4, 155, 40);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'gnt.reportr                                                      ', N'must be in report.report where phrasrep=r                                       ', 1, 1, 2, 20, 41);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'gnt.unit                                                         ', N'must be in report.report where phrasrep=f                                       ', 1, 1, 3, 21, 42);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.upfunc (for gnt.report)                                   ', N'=report.upfunc(for gnt.phras2)  [report and phras2 are upfunc compatible]       ', 1, 1, 5, 153, 43);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (9, N'class=f and kaigrp>0 (finite verbs in conjunction group)         ', N'must have the same unit                                                         ', 1, 1, 5, 151, 44);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (10, N'phras2=FRAG and hdptr>0 (bound fragment)                         ', N'must be direct discourse report=DD/SUBJD                                        ', 1, 1, 2, 148, 45);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'reg kai grp member b between a and c (intermingled gntnum2)      ', N'a and b must differ by report or class to untangle them                         ', 1, 1, 1, 147, 46);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'added elliptical row (ellips>'' '')                                ', N'rn must be unique (rn is provisional physical seq number)                       ', 1, 1, 2, 146, 47);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'added elliptical row (ellips>'' '')                                ', N'gntnum must be unique (gntnum is permanent uniq key)                            ', 1, 1, 3, 145, 48);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'b.ellips$''12'' and b.point3=a.gntnum (elliptical source model     ', N'match gramclas,gend,numb,case,pers,tens,mood,voic,mood1                         ', 1, 1, 4, 144, 49);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'ellips$''12'' & point3=gntnum & lemprofil=lemprofil (source)       ', N'word = (word)                                                                   ', 1, 1, 5, 143, 50);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'ellips$''12'' & point2=gntnum (context borrow source: ellipsis     ', N'lemprofil=source lemprofil                                                      ', 1, 1, 6, 142, 51);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'ellips>'' '' look at clause source row gntnum=gntnum+200000        ', N'must match verse,sen,period,period2,bk                                          ', 1, 1, 7, 141, 52);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'ellips>'' ''                                                       ', N'gntnum-2000000, point2, point3 must be/match original rows.                     ', 1, 1, 8, 140, 53);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'ellips>'' '' then (typ,wprofil,orig,seq empty)                     ', N'and class,word,gramtag,lemprofil,point2,point3,period full                      ', 1, 1, 10, 18, 54);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'ellips>'' ''                                                       ', N'must have more than one subordinate to justify added row                        ', 1, 1, 9, 17, 55);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'ellips='' ''                                                       ', N'must not have () in word, gntnum>200000 (elliptical traits)converse of coml     ', 1, 1, 11, 80, 56);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'report=SUBJ more than one per verb (hdptr)                       ', N'all must be joined by same kaigrp>0 (may be asyndeton kaityp=a)                 ', 1, 1, 1, 139, 57);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (11, N'2 main clauses (hdptr=0) (subset of sentence)                    ', N'must not be intermingled physically (depends on hier, mcn) (tight)              ', 1, 1, 1, 138, 58);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=OP2 (obj of irregular prep)                               ', N'needs phras2=P2 and vice versa (irregular preposition)                          ', 1, 1, 1, 137, 59);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (13, N'hdptr chain (exception excode=x, period)                         ', N'must stay within the NU sentence period (rank 0 hdptr=0 has same bk,period      ', 1, 1, 1, 136, 60);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'row (gntnum) graduated to complete sentence temdbf3              ', N'no incomplete gntnum not in tempdbf3 may point (hdptr) to it.                   ', 1, 2, 1, 135, 61);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.inf=Y for this gnt.report                                 ', N'the word with this report must have inferiors                                   ', 1, 3, 1, 134, 62);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'hdptr>0 or unit=ICLAU,FRAG or report=DCLA(fin verb complet)      ', N'all fin verb in NU sentence must be complete (finish what was started) temp     ', 1, 2, 2, 30, 63);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'all but 2 words in NU sentence complete                          ', N'NU sentence must be complete (finish what was started) temp                     ', 1, 2, 3, 31, 64);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'word minimally complete (hdptr>0/unit=ICLAU,FRAG/rport=DCLA      ', N'finish the word with report>'' ''                                                 ', 1, 2, 4, 32, 65);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (6, N'word in incomplete sentences (not in tempdbf3)                   ', N'hdptr may not cross into complete tempdbf3                                      ', 1, 2, 5, 35, 66);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (14, N'a.hdptr, b.hdptr (proximal and distal)                           ', N'must be hierarchal, not circular                                                ', 1, 1, 1, 112, 67);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.sreport>'' '' &b.gntnum=a.hdptr (this report has 1 sup.     ', N'b.report=a.sreport (the superior.report must match)                             ', 1, 2, 2, 194, 68);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.sreport=Y for report/phras/phras2                         ', N'this word must have superiors                                                   ', 1, 2, 5, 194, 69);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'a.sartic=N and a.hdptr=b.gntnum                                  ', N'word with this report must have anarthrous superior                             ', 1, 2, 7, 106, 70);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'a.sartic=Y and a.hdptr=b.gntnum                                  ', N'word with this report must have articular superior                              ', 1, 2, 8, 105, 71);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.ord=1                                                     ', N'superior must precede inferior (for this report)                                ', 1, 2, 9, 103, 72);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.ord=2                                                     ', N'inferior must precede superior                                                  ', 1, 2, 10, 102, 73);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'artic=Y                                                          ', N'word with this report must be articular                                         ', 1, 2, 11, 98, 74);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'artic=N                                                          ', N'word with this report must be anarthrous                                        ', 1, 2, 12, 100, 75);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report=NPNDN/NPEND and class=NPJp (artic=1)                      ', N'word is articular                                                               ', 1, 2, 13, 99, 76);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'rcase=*                                                          ', N'superior-inferior gend must match for this report                               ', 1, 2, 16, 93, 77);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'rcase=*                                                          ', N'superior-inferior numb must match for this report                               ', 1, 2, 17, 92, 78);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'rcase=*/=                                                        ', N'superior-inferior case must match for this report                               ', 1, 2, 18, 91, 79);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'rcase=NGDA                                                       ', N'gnt.case=report.rcase                                                           ', 1, 2, 19, 90, 80);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (5, N'class=A (comprehensive)                                          ', N'its report has upfunc=A (rclass=A) or (phras2=CLASA,CNTRA, upfunc=S)            ', 1, 2, 2, 65, 81);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (5, N'report=A,ARTI,ARTP,ART(class=A as article excpt 2nd pos ART2     ', N'any word can have max 1 report=article (2nd position does not report)           ', 1, 2, 3, 70, 82);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (5, N'word has adj with J1,JP1 (first position embedded adj)           ', N'must have only one of these plus 1 article report=A                             ', 1, 3, 1, 69, 83);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (5, N'word has adj with J2 (second pos trailing adj)                   ', N'must have trailing article (2nd pos report=ART2                                 ', 1, 3, 2, 68, 84);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.upfunc=A (&class=A) [note ART2 not same hdptr)            ', N'word (superior) must have max 1 article (equiv sqlnum=70)                       ', 1, 2, 19, 67, 85);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (5, N'a.report=ART2 and a.hdptr=b.gntnum                               ', N'b.report=J2  (trailing article before 2nd/3rd position attributive adj)         ', 1, 2, 2, 71, 86);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'kaigrp>0 and case>'' ''                                            ', N'kaigrp has max 1 case                                                           ', 1, 1, 2, 182, 87);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=OP                                                        ', N'superior needs unit=P (and vice versa)                                          ', 1, 2, 2, 63, 88);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'case of row with report=OP                                       ', N'must agree with case of GRAMCORD.gramtag for unit=P                             ', 1, 2, 3, 61, 89);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'pred nom report=PNJ,PNS,PERIF                                    ', N'must agree in number with subject                                               ', 1, 3, 1, 59, 90);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'pred nom report=PNJ,PNS,PERIF                                    ', N'must agree in gend with subject                                                 ', 1, 3, 2, 58, 91);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'pred nom report=PNJ,PNS,PERIF (redund report.case=N sql=91)      ', N'must agree in case with subject                                                 ', 1, 3, 3, 57, 92);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=PNJ,PNS,PERIF,CIR                                         ', N'must agree in gend with subject unless subj has mixed gender                    ', 1, 3, 4, 55, 93);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.inf=N for this gnt.report                                 ', N'the word with this report must not have inferiors                               ', 1, 3, 2, 50, 94);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.inf>'' '' and not Y/N for this gnt.report                   ', N'the word with this report must have a particular inferior report                ', 1, 3, 2, 51, 95);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'class=O & report=SUBJ & pers=123 of superior with class=f        ', N'personal pronoun person must match finite verb person                           ', 1, 2, 4, 44, 96);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=CIR,PERIF,PNJ,PNJP,PNSP,CALL, nom plural                  ', N'may not report to sgl verb unless they are neuter                               ', 1, 3, 5, 43, 97);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=CIR,PERIF,PNJ,PNJP,PNSP,CALL, nom sgl                     ', N'may not report to pluralverb                                                    ', 1, 3, 6, 42, 98);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'report=SUBJ numb=S/P (report to finite verb class=f)             ', N'superior verb must match number (except neuter plural subj may have sgl vrb     ', 1, 1, 2, 41, 99);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=GNABS                                                     ', N'needs subordinate SUBJG                                                         ', 1, 5, 1, 183, 100);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'inferior of kaigrp member (whether shared or not) shardinf       ', N'must report to a proximal member (gntnum2)                                      ', 1, 1, 3, 16, 101);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'validate corresp.dbf                                             ', N'unique key gntnum,subgntnum                                                     ', 1, 1, 4, 15, 102);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'asyndeton kaigrp member (kaityp=a)                               ', N'should not have conjunction                                                     ', 1, 1, 5, 13, 103);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'non-initial kaigrp member                                        ', N'should have conjunction if kaisub=blank or not if kaisub=a                      ', 1, 1, 6, 12, 104);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'kaigrp = gntnum                                                  ', N'of first member of the kaigrp (kaityp=a/blank)                                  ', 1, 1, 8, 6, 105);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'kaigrp                                                           ', N'needs multiple regular members but 1 hdptr                                      ', 1, 1, 9, 4, 106);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (2, N'a.shardinf>0 a.hdptr=b.gntnum                                    ', N'b.kaigrp>0 and b.kaityp=a/blank                                                 ', 1, 1, 9, 3, 107);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=PAJ,PAS,PAJP,PASP (obj compl) of non-link verb:vt$en      ', N'must be paired with DO                                                          ', 1, 4, 2, 189, 108);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (3, N'passive/middle verbs                                             ', N'may not have report=DO/DOP respectively                                         ', 2, 1, 6, 186, 109);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=PAJ,PAS,PAJP,PASP ("pred nom") of link verb:vt$en         ', N'superior link verb must be infinite (class=np)                                  ', 1, 4, 3, 190, 110);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (12, N'report=DO2 (bitransitive / double accusative)                    ', N'needs verb EROTAW/AITAW (PAJ,PAS,PAJP,PASP need other ctrl verb)                ', 1, 4, 4, 191, 111);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (8, N'report.sreport=N for report/phras/phras2                         ', N'this word may not have superiors                                                ', 1, 2, 22, 194, 112);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (15, N'class derived mechanically from gramclas,mood                    ', N'IIF(gramclas=''V'',IIF(mood$''NP'',lower(mood),''f''),gramclas)                       ', 1, 1, 1, 196, 113);

INSERT INTO [syntxreq] ([OVERNUM], [CONDITION], [REQ], [ORD1], [ORD2], [ORD3], [SQLNUM], [PRK1SNTXR]) VALUES (16, N'relative pronoun and antecedent                                  ', N'must agree in gender                                                            ', 1, 1, 2, 197, 114);

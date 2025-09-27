INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'*', N'fully concordant with its head                              ', 51, N'see sqlnum=90,91,92,93', 20, 9);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'=', N'case concordant with its head                               ', 41, N'see sqlnum=90,91', 12, 10);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'A', N'fixed accusative report                                     ', 65, N'sqlnum=90,91 require case concordance', 22, 4);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'C', N'fully concordant with its secondary (advptr )headword(CIROB ', 1, N'syntxsql1.prg caseder/num autopopulation routine for rcase=C (report=CIROB)
*[[230 resume caseder from 120 and 170, after art
*transfer caseder from source to destination for rcase=c,C,W (report=OCIR,CIROJ,CIROB,THC,THCN)
*8feb24 rcase=C now reduced to CIROB which uses refadv instead of octhanptr
sele b.gntnum,a.caseder from gnt a, gnt b,report r ;
	where b.report=r.report AND r.rcase=''C'' AND a.gntnum=b.refadv;
	into cursor temp1
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1 addi
replace caseder WITH temp1.caseder,casedernum WITH 4 FOR EMPTY(caseder) AND temp1.gntnum>0

*old below
sqlnum=408
essentially report=''OC'' usually has a specific absolute case (eg rcase=A)  and a case concordance requirement sqlnum=409 matching the head of the secondary relation.

SELECT syntxsql
BROWSE LAST FOR ''rcase''$wholesql

', 0, 7);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'D', N'fixed dative report                                         ', 34, N'see sqlnum=90,91', 10, 3);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'G', N'fixed genitive report                                       ', 52, N'see sqlnum=90,91', 16, 2);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'N', N'fixed nominative report                                     ', 49, N'see sqlnum=90,91', 17, 1);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'P', N'OP case concordant with head preposition in gnt.casegov     ', 2, N'see sqlnum=61. see casedernum=3 comment. see autopopulation for casedernum=3 in syntxsql1
advptr for CIROB (oblique circumstantial participle 30 occurrences) refers to the source of the CIROB 
	which gives the case which matches the CIROB case and determines caseder. there are no casexcep.
	
', 1, 6);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'V', N'fixe vocative report                                        ', 3, N'see sqlnum=90,91', 1, 5);

INSERT INTO [rcase] ([RCASE], [RCASEDESCR], [CNT], [COMMENT], [PCT], [ROWORD]) VALUES (N'W', N'method of choosing case head of WS complement (grel=WC      ', 2, N'12Feb24 see casedernum.comment under casedernum=5 to get the big picture of rcase=W for all grel=WC/WCJ driving the autopopulation of gnt.casedernum=5,6 for the purpose of completing gnt.caseder the functional case of declensional reports.
See colnam.comment under colnam=RCASE for the big picture of how rcase drives casedernum,caseder along with casexcep.

see sqlnum=217, 667


WC (complement of WS) always has an WSV head, which always has a verbal head
SELECT * from gnt WHERE report=''WC'' AND NOT hdptr in (sele b.gntnum FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''WSV'' AND a.lxclass=''V'')



sqlnum=667 validates WC (WS complement) case if its WSV head.restptr>0
WC.case=case of secondary relation head pointed to by WSV.octhanptr (where WSV is the WS head of the WC)

Background Outline Setting of WS
1. WS=SCONJ
2. WS has report WST (no WC)
3. WS has report WSV and verbal head and dependent WS complement with report=WC.
	A. octhanptr=0 (see sqlnum=217)
	B. octhanptr>0 (sqlnum=667)

Note that the WSV is capable of determining whether the octhanptr=0 or not.
The WC cannot do that.
But the WC is the declensional item that requires RCASE in report.dbf.
So when report.rcase=W, 
	then some WC are nominative
	some WC are determined by their participial grandfather case
	some WC are determined by their secondary relation grandfather case.

', 1, 8);

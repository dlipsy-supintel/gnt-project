INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'd', N'd', N'direct discourse with licensed discourse control verb                           ', 632, 41, 1, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=d dependent direct discourse grel=DD 39%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'd', N'X', N'direct epexegetical or this cleft clause                                        ', 83, 5, 2, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=X direct epegetical or this cleft grel=EPEX,TCLFT and claustyp=M 5%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'd', N's', N'direct subject of a passive discourse control verb                              ', 46, 3, 3, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=X direct discours subject, report=SUBJD  3%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'd', N'C', N'direct call                                                                     ', 33, 2, 4, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=C direct call, CALL in report and report.rdiscours=D 2%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'd', N'q', N'direct quote marked by a quote article                                          ', 8, 1, 5, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=q discourse in quote article 1%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'd', N'a', N'direct nominative appositive of oblique head                                    ', 6, 0, 6, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=a direct nominative appositive of oblique head    report=APPD 0%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'e', N'e', N'direct extended (independent) discourse                                         ', 201, 11, 7, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=e direct extended discourst hdptr=0, eqptr>0  12%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'i', N'i', N'indirect noninfinitival discourse with licensed discourse control verb          ', 336, 20, 8, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=i indirect noninfinitival discourse with licensed discourse control verb          grel=ID and class=f  21%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'i', N'x', N'indirect epexegetical or this cleft clause                                      ', 132, 7, 9, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=x indirect epegetical or this cleft grel=EPEX,TCLFT and claustyp=QRS 7%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'i', N'n', N'indirect infinitival discourse with licensed discourse control verb             ', 115, 7, 10, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=n indirect infinitival discourse with licensed discourse control verb          grel=ID and class=n  7%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'i', N'c', N'indirect call                                                                   ', 14, 1, 11, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=c indirect call, CALL in report and report.rdiscours=I 1%');

INSERT INTO [disctyp2] ([DISCTYP], [DISCTYP2], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'i', N'g', N'indirect discourse of a verbal noun agent                                       ', 5, 0, 12, N'SELECT dd.roword,dd.descr,d.disctyp2,r.rdiscours,eqptr>0 as eq,hdptr=0 as indep,a.* ;
	FROM gnt a,discstruhd d,report r,disctyp2 dd WHERE d.disctyp2=dd.disctyp2 AND a.gntnum=d.discstruhd AND r.report=a.report ;
	INTO CURSOR temp1

SELECT disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report,COUNT(*),ROUND(COUNT(*)/15.8,0) as pct,MIN(class),MAX(class),;
	MIN(claustyp),MAX(claustyp),COUNT(distinct class) FROM temp1 ;
	GROUP BY roword,disctyp2,descr,indep,rdiscours,eq,dfunc,grel,report INTO cursor disctyp2_by_grel

disctyp2=g indirect discourse of a verbal noun agent  report=IDAG  0%');

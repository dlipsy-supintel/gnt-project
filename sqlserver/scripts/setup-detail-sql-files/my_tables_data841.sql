INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'P', N'vv parent with UK (paired with X)                                               ', N'N', N'V', N' ', N'P', N' ', 205, 1, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'

SELECT b.* from colnam a,fcolnam b 
	WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 							b is in a vv parent/source table, i.e. it is a parent or source
	AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' 										b is a UK
	AND EMPTY(a.vvmafilnam) 															b does not have a parent alias, i.e. it is not a child alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 		b is not a parent alias
	AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam)	b has a child in a different file (it is a same-colnam parent)
	INTO CURSOR temp1', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'p', N'vv parent with UK,  vv child alias (paired with x)                              ', N'a', N'V', N' ', N'P', N' ', 7, 2, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' AND NOT EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) into cursor temp1', N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' AND NOT EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) into cursor temp1

SELECT b.* from colnam a,fcolnam b 
	WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 							b is in a vv parent/source table, i.e. it is a parent or source
	AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' 										b is a UK
	AND NOT EMPTY(a.vvmafilnam) 														b has a parent alias, i.e. it is a child alias
	AND b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 			b is a parent alias
	AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam)	b has a child in a different file, i.e.it is a same-colnam parent
	INTO CURSOR temp1', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'A', N'vv parent alias with UK, in 1 table only under this colnam                      ', N'A', N'V', N'V', N' ', N' ', 4, 5, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' AND EMPTY(a.vvmafilnam) AND b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'

SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 
	AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' 												b.colnam is a UK
	AND EMPTY(a.vvmafilnam) 																	b.colnam is not a child alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 				b.colnam is a parent alias
	AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 		b.colnam is only in b.filnam, i.e. is not a same-colnam parent
	INTO CURSOR temp1
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'S', N'vv source with no UK, not a vv child (paired with Y)                            ', N'N', N' ', N' ', N'S', N' ', 38, 6, N'SELECT b.* from colnam a,fcolnam b WHERE  b.coltype<>''C'' AND a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'


SELECT b.* from colnam a,fcolnam b WHERE  b.coltype<>''C'' 							
	AND a.colnam=b.colnam AND a.vvmfilnam=b.filnam 								b is in a vv parent/source table, i.e. it is a parent or source
	AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' 									b is not a UK
	AND EMPTY(a.vvmafilnam) 															b does not have a parent alias, i.e. it is not a child alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 		b is not a parent alias
	AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 	b has a child in a different file, i.e.it is a same-colnam source in this case
	INTO CURSOR temp1

SELECT b.* from colnam a,fcolnam b WHERE  b.coltype<>''C'' AND a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND NOT EMPTY(a.vvmafilnam) AND b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND not b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N's', N'vv source with no UK, also vv child alias (paired with y)                       ', N'a', N' ', N' ', N'S', N' ', 28, 7, N'SELECT a.coltype,b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND NOT EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'

SELECT a.coltype,b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 
	AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' 									not a UK
	AND NOT EMPTY(a.vvmafilnam) 														has a parent alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 		not a child alias
	AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 	has no child (not a simple parent)
	INTO CURSOR temp1
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'D', N'the valid values are given in codes/ncodes under colnam                         ', N'N', N' ', N' ', N'N', N' ', 318, 8, N'SELECT * from fcolnam WHERE coltype=''VL'' INTO CURSOR temp1', NULL, 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'C', N'the colnam itself indicates the valid values                                    ', N'N', N' ', N' ', N'N', N' ', 43, 9, N'SELECT * from fcolnam WHERE coltype=''C '' INTO CURSOR temp1', NULL, 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'U', N'colnam in only 1 table (technically vv source), UK but not alias                ', N'N', N'V', N'V', N'N', N' ', 120, 10, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' AND EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'


SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 
	AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' 												b.colnam is a UK
	AND EMPTY(a.vvmafilnam) 																	b.colnam is not a child alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 				b.colnam is not an parent alias
	AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 		b.colnam is only in b.filnam
	INTO CURSOR temp1
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'u', N'colnam in only 1 table (technically vv source), UK, also vvchild alias          ', N'a', N'V', N'V', N'N', N' ', 10, 11, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' AND NOT EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'


SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 
	AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' 												b.colnam is a UK
	AND NOT EMPTY(a.vvmafilnam) 																b.colnam is not a child alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 				b.colnam is not an parent alias
	AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 		b.colnam is only in b.filnam
	INTO CURSOR temp1
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'O', N'colnam in only 1 table (technically vv source) not UK, not child/parent alias   ', N'N', N' ', N'V', N'N', N' ', 242, 12, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA,C  ,VL '' AND EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'


SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 
	AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' 											b.colnam is not a UK
	AND EMPTY(a.vvmafilnam) 																	b.colnam is not a child alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 				b.colnam is not an parent alias
	AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 		b.colnam is only in b.filnam
	INTO CURSOR temp1
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'o', N'colnam in only 1 table (technically vv source) not UK, vv child alias           ', N'a', N' ', N'V', N'N', N' ', 102, 13, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA,C  ,VL '' AND NOT EMPTY(a.vvmafilnam) AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'


SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 
	AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' 											b.colnam is not a UK
	AND NOT EMPTY(a.vvmafilnam) 																b.colnam is a child alias
	AND NOT b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 				b.colnam is not an parent alias
	AND NOT b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 		b.colnam is only in b.filnam
	INTO CURSOR temp1
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'K', N'vv child of vv parent with UK (paired with PQ), also alias parent               ', N'A', N' ', N' ', N'N', N'V', 615, 14, N'SELECT b.*,c.vvmafilnam from fcolnam a,fcolnam b,colnam c WHERE a.colnam=c.colnam AND a.colnam=b.colnam AND a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND EMPTY(c.vvmafilnam) INTO CURSOR temp1', N'SELECT b.*,c.vvmafilnam from fcolnam a,fcolnam b,colnam c WHERE a.colnam=c.colnam AND a.colnam=b.colnam AND a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' AND EMPTY(c.vvmafilnam) INTO CURSOR temp1

SELECT b.*,c.vvmafilnam from fcolnam a,fcolnam b,colnam c 
	WHERE a.colnam=c.colnam AND a.colnam=b.colnam 
	AND a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' 			a.filnam+colnam is UK 
	AND NOT b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' 		b.filnam+colnam is not UK
	AND EMPTY(c.vvmafilnam)								a.colnam is not a child alias
	

', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'Y', N'vv child of vv source without UK (paired with S)                                ', N'N', N' ', N' ', N'N', N'V', 58, 16, N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND EMPTY(a.vvmafilnam) INTO CURSOR temp1', N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND EMPTY(a.vvmafilnam) into cursor temp1

SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam 
	AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' 		b.colnam has no UK colnam
	AND NOT EMPTY(a.vvmfilnam) 									b.colnam has a source filnam
	AND a.vvmfilnam<>b.filnam 										b.filnam is not the source filnam
	AND EMPTY(a.vvmafilnam)										b.colnam is not a child alias
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'k', N'vv child of vv parent with UK, also vv child alias (paired with pQq) also par al', N'B', N' ', N' ', N'N', N'V', 55, 17, N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND NOT EMPTY(a.vvmafilnam) INTO CURSOR temp1', N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND NOT EMPTY(a.vvmafilnam) INTO CURSOR temp1

SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam 
	AND a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' 	a.colnam is UK (a.colnam=b.colnam)
	AND NOT EMPTY(a.vvmfilnam) 							b.colnam has source file
	AND a.vvmfilnam<>b.filnam 								b.filnam+b.colnam are not in the source file
	AND NOT EMPTY(a.vvmafilnam) 							b.colnam has a parent alius
	INTO CURSOR tempx									


Y
SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND EMPTY(a.vvmafilnam) INTO CURSOR temp1


SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam 
	AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' 		colnam is not UK
	AND NOT EMPTY(a.vvmfilnam) 									colnam has a source
	AND a.vvmfilnam<>b.filnam 										colnam is not in source
	AND EMPTY(a.vvmafilnam)										colnam is not a child alias

y

SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND NOT EMPTY(a.vvmafilnam) INTO CURSOR temp1


SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam 
	AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' 		colnam is not UK
	AND NOT EMPTY(a.vvmfilnam) 									colnam has a source
	AND a.vvmfilnam<>b.filnam 										colnam is not in source table
	AND NOT EMPTY(a.vvmafilnam)									colnam is a child alias
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'y', N'vv child of vv source without UK,, also vv child alias (paired with sQ)         ', N'a', N' ', N' ', N'N', N'V', 28, 19, N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND NOT EMPTY(a.vvmafilnam) INTO CURSOR temp1', N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND NOT EMPTY(a.vvmfilnam) AND a.vvmfilnam<>b.filnam AND NOT EMPTY(a.vvmafilnam) INTO CURSOR temp1


SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam 
	AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' 		colnam is not UK
	AND NOT EMPTY(a.vvmfilnam) 									colnam has a source
	AND a.vvmfilnam<>b.filnam 										colnam is not in source table
	AND NOT EMPTY(a.vvmafilnam)									colnam is a child alias

', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'z', N'vv child alias, no vv source table under this colnam (paired with Q)            ', N'a', N' ', N' ', N'N', N' ', 26, 20, N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND EMPTY(a.vvmfilnam) AND NOT EMPTY(a.vvmafilnam) INTO CURSOR temp1', N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND EMPTY(a.vvmfilnam) AND NOT EMPTY(a.vvmafilnam) INTO CURSOR temp1

SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam 
	AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' 		colnam is not UK
	AND EMPTY(a.vvmfilnam) 										colnam has no source
	AND NOT EMPTY(a.vvmafilnam)									colnam is a child alias
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'R', N'reusable column in more than one table but with uncoordinated values            ', N'N', N' ', N' ', N'N', N' ', 555, 21, N'
*list of the 27 colnam that are reusable.
SELECT fcoltype,colnam,count(*),MIN(filnam),MAX(filnam) FROM fcolnam WHERE vvtype=''R'' GROUP BY fcoltype,colnam

*don''t know what this represents
SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND EMPTY(a.vvmfilnam) AND EMPTY(a.vvmafilnam) INTO CURSOR temp1
', N'SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' AND EMPTY(a.vvmfilnam) AND EMPTY(a.vvmafilnam) INTO CURSOR temp1

SELECT b.* from colnam a,fcolnam b WHERE a.colnam=b.colnam 
	AND NOT a.coltype$''ORS,PK ,UK ,ORD,PKA,UKA ,C  ,VL '' 		colnam is not UK
	AND EMPTY(a.vvmfilnam) 										colnam has no source
	AND EMPTY(a.vvmafilnam)										colnam is not a child alias
', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'Q', N'vv parent with UK, vv parent alias (paired with Xopsxyz)                        ', N'A', N'V', N' ', N'P', N' ', NULL, 3, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' AND EMPTY(a.vvmafilnam) AND b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'



SELECT b.* from colnam a,fcolnam b 
	WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 							b is in a vv parent/source table, i.e. it is a parent or source
	AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA '' 										b is a UK
	AND EMPTY(a.vvmafilnam) 															b does not have a parent alias, i.e. it is not a child alias
	AND b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 			b is a parent alias
	AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam)	b has a child in a different file, i.e.it is a same-colnam parent
	INTO CURSOR temp1', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'q', N'vv parent with UK, vv parent alias, vv child alias, vv same-colnam child LEMMA  ', N'B', N'V', N' ', N'P', N' ', 28, 4, N'SELECT b.* from colnam a,fcolnam b WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA'' AND NOT EMPTY(a.vvmafilnam) AND b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) INTO CURSOR temp1', N'


SELECT b.* from colnam a,fcolnam b 
	WHERE  a.colnam=b.colnam AND a.vvmfilnam=b.filnam 							b is in a vv parent/source table, i.e. it is a parent or source
	AND b.coltype$''ORS,PK ,UK ,ORD,PKA,UKA''										b is a UK
	AND NOT EMPTY(a.vvmafilnam) 														b has a parent alias, i.e. it is a child alias
	AND b.filnam+b.colnam in (sele vvmafilnam+vvmalias FROM colnam) 			b is a parent alias, of course
	AND b.colnam in (sele x.colnam FROM fcolnam x WHERE x.filnam<>b.filnam) 	b has a child in a different file, i.e.LEMMA is also a same-colnam parent
																							(although this is not part of the necessary condition of vvtype=a)
	INTO CURSOR temp1', 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'X', N'vv child of vv parent with UK (paired with PQ)                                  ', N'N', N' ', N' ', N'N', N'V', 615, 15, NULL, NULL, 0);

INSERT INTO [vvtypeobs] ([VVTYPE], [DESCR], [ACOLTYPE], [VVUK], [VV1TAB], [VVPARSOURC], [VVCHILD], [CNT], [ROWORD], [WHOLESQL], [COMMENT], [ERRCNT]) VALUES (N'x', N'vv child of vv parent with UK, also vv child alias (paired with pQq)            ', N'a', N' ', N' ', N'N', N'V', 55, 18, NULL, NULL, 0);

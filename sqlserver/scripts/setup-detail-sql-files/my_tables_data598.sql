INSERT INTO [modrulmenu] ([MODRULMOD], [MODRULMENU], [DESCR], [PROCNAM], [BASFILNAM], [MODRULMPRG]) VALUES (2, 1, N'gender_accord_rule_menu                                                         ', N'gamenu1             ', N'MODRULOUTLIN        ', N'SELECT a.modrulnum2,padr(ltrim(a.modruldesc),80) as modruldesc,a.cnt,a.excep,00 as roword FROM tempdbf1 a,temp6 b WHERE a.modrulnum2=b.modrulnum2 AND a.sqlnum=b.sqlnum ORDER BY a.modrulnum2 INTO dbf gamenu1');

INSERT INTO [modrulmenu] ([MODRULMOD], [MODRULMENU], [DESCR], [PROCNAM], [BASFILNAM], [MODRULMPRG]) VALUES (2, 2, N'gender_accord_rule_sqlnum_menu                                                  ', N'gamenu2             ', N'MODRULOUTLIN        ', N'SELECT modrulnum2,modruldesc,sqlnum,cnt,excep,00 as roword FROM tempdbf1 ORDER BY mrord INTO dbf gamenu2
replace all roword with recno()');

INSERT INTO [modrulmenu] ([MODRULMOD], [MODRULMENU], [DESCR], [PROCNAM], [BASFILNAM], [MODRULMPRG]) VALUES (2, 3, N'gender_accord_rule_gendexcep1_menu                                              ', N'gamenu3             ', N'GAMENU3             ', N'SELECT a.modrulnum2, ''  ''+c.descr100 as  modruldesc,COUNT(*) as excep,a.gendexcep1 FROM gamenu0 a ;
	INNER JOIN codes c ON c.colnam=''GENDEXCEP1'' AND c.code=a.gendexcep1 GROUP BY a.modrulnum2,a.gendexcep1,c.descr100;
	into dbf tempdbf1b
SELECT modrulnum2,modruldesc,cnt,excep,'' '' as gendexcep1,roword from gamenu1 into dbf tempdbf1a
APPEND FROM tempdbf1b
SELE * FROM tempdbf1a order by modrulnum2,gendexcep1 into dbf gamenu3
replace all roword with recno()');

INSERT INTO [modrulmenu] ([MODRULMOD], [MODRULMENU], [DESCR], [PROCNAM], [BASFILNAM], [MODRULMPRG]) VALUES (2, 4, N'gender_accord_rule_sqlnum_excep_menu                                            ', N'gamenu4             ', N'GAMENU4             ', N'SELECT a.modrulnum2, ''  ''+''      ''+g.descr as modruldesc,a.sqlnum,COUNT(*) as excep,a.gendexcep FROM gamenu0 a ;
	INNER JOIN gendexcep g ON g.gendexcep=a.gendexcep GROUP BY a.modrulnum2,a.sqlnum,a.gendexcep,g.descr;
	into dbf tempdbf1b
sele modrulnum2,modruldesc,0000 as sqlnum,excep,'' '' as gendexcep from gamenu1 where modrulnum2>0 into dbf tempdbf1a
append from tempdbf1b
SELECT *,00 as roword FROM tempdbf1a ORDER BY modrulnum2,sqlnum,gendexcep INTO dbf gamenu4
replace all roword with recno()');

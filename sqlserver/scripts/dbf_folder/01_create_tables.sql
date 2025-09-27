-- SQL Server table creation script

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
GO

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
GO

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
GO

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
GO

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
GO

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
GO

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
GO

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
GO

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
GO

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
GO

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
GO

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
GO

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
GO

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [fclass10] (
    [fclass10] NVARCHAR(1),
    [fclas10nam] NVARCHAR(20),
    [cat] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [const] (
    [const] INT,
    [desc1] NVARCHAR(80),
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10),
    [consttyp] INT
);
GO

CREATE TABLE [accinfltyp] (
    [accinfltyp] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [cnstoutlin] (
    [cnstrdescr] NVARCHAR(103),
    [cnstcnt] INT,
    [negcnt] INT,
    [cnstnum] INT,
    [lev] INT,
    [cnstrow] INT,
    [cnstrow2] INT,
    [ordfactor] NVARCHAR(9),
    [prk1cnstol] INT
);
GO

CREATE TABLE [cursr] (
    [cursrnam] NVARCHAR(40),
    [cursr] NVARCHAR(MAX),
    [descr] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [firstdate] DATE
);
GO

CREATE TABLE [nonnorm] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [nnsql] NVARCHAR(MAX),
    [fcolnum] INT
);
GO

CREATE TABLE [numbexcep] (
    [numbexcep] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [numb] NVARCHAR(1),
    [numbh] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [pstem3] (
    [pstem3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [msaoristyp] NVARCHAR(2),
    [roword] INT
);
GO

CREATE TABLE [dualuk] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1ukcoln] INT,
    [ukwhere] NVARCHAR(100),
    [uk1uk] INT,
    [uk1dualuk] INT
);
GO

CREATE TABLE [cnstlem] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [uk1cnstp] INT,
    [prk1cnstl] INT
);
GO

CREATE TABLE [dhcfunc] (
    [dhcfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [syntagnam] NVARCHAR(22)
);
GO

CREATE TABLE [isn] (
    [drsen] INT,
    [isn] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxcat] (
    [lxcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [parsed] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [defdfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [catstruc] NVARCHAR(6),
    [catstrunam] NVARCHAR(22)
);
GO

CREATE TABLE [utf8indx] (
    [filnam] NVARCHAR(20),
    [col1] NVARCHAR(120),
    [col2] NVARCHAR(30),
    [utf8filnam] NVARCHAR(20),
    [path] NVARCHAR(100)
);
GO

CREATE TABLE [ppvstem] (
    [ppvstem] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [mscjug] (
    [mscjug] NVARCHAR(3),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mscjug6] NVARCHAR(6),
    [cnt] BIGINT,
    [mslemma] NVARCHAR(26),
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [augment] (
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1aug] INT,
    [comment] NVARCHAR(MAX),
    [augtyp] NVARCHAR(1)
);
GO

CREATE TABLE [ddattrib1] (
    [accrul1] INT,
    [isosyl] NVARCHAR(1),
    [ddcacctyp3] INT
);
GO

CREATE TABLE [filarea] (
    [filareanum] INT,
    [filarea] NVARCHAR(100)
);
GO

CREATE TABLE [lotyp] (
    [lotyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [example] (
    [bkchapvers] NVARCHAR(7),
    [example] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1exmpl] INT
);
GO

CREATE TABLE [backs] (
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT,
    [pct] INT,
    [uk1backs] INT
);
GO

CREATE TABLE [aphtyp] (
    [aphtyp] NVARCHAR(4),
    [cnt] BIGINT,
    [aphmposstr] NVARCHAR(4),
    [aphmtypstr] NVARCHAR(4),
    [roword] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vvfcoltype] (
    [vvtype] NVARCHAR(1),
    [fcoltype] NVARCHAR(2),
    [vvfcoltype] NVARCHAR(3),
    [vvfcoltypp] NVARCHAR(3),
    [roword] INT,
    [cnt] BIGINT,
    [coltyp] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1)
);
GO

CREATE TABLE [acctyps] (
    [acctyps] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [mdecl_eldecl] (
    [mdecl] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [cnt] BIGINT,
    [uk1emdecl] INT
);
GO

CREATE TABLE [cnsthier] (
    [cnstrow] INT,
    [cnstrow2] INT,
    [cnstrord] NVARCHAR(1),
    [prk1cnstrh] INT
);
GO

CREATE TABLE [casedernum] (
    [casedernum] INT,
    [casedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
GO

CREATE TABLE [epage] (
    [descrip1] NVARCHAR(120),
    [per] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [prk1epage] INT
);
GO

CREATE TABLE [cnstrules] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnstrule] INT,
    [uk1cnstp] INT
);
GO

CREATE TABLE [callset] (
    [callset] NVARCHAR(8),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [files] (
    [filename] NVARCHAR(30),
    [curdate] DATE,
    [comment] NVARCHAR(MAX),
    [ext] NVARCHAR(3),
    [systm] NVARCHAR(20),
    [filnam] NVARCHAR(20),
    [delstat] NVARCHAR(1)
);
GO

CREATE TABLE [nuacirreg] (
    [nuacirreg] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vmslextyp] (
    [vmslextyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

-- SQL Server table creation script

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
GO

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
GO

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
GO

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
GO

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
GO

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
GO

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
GO

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
GO

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
GO

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
GO

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
GO

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
GO

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
GO

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [fclass10] (
    [fclass10] NVARCHAR(1),
    [fclas10nam] NVARCHAR(20),
    [cat] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [const] (
    [const] INT,
    [desc1] NVARCHAR(80),
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10),
    [consttyp] INT
);
GO

CREATE TABLE [accinfltyp] (
    [accinfltyp] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [cnstoutlin] (
    [cnstrdescr] NVARCHAR(103),
    [cnstcnt] INT,
    [negcnt] INT,
    [cnstnum] INT,
    [lev] INT,
    [cnstrow] INT,
    [cnstrow2] INT,
    [ordfactor] NVARCHAR(9),
    [prk1cnstol] INT
);
GO

CREATE TABLE [cursr] (
    [cursrnam] NVARCHAR(40),
    [cursr] NVARCHAR(MAX),
    [descr] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [firstdate] DATE
);
GO

CREATE TABLE [nonnorm] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [nnsql] NVARCHAR(MAX),
    [fcolnum] INT
);
GO

CREATE TABLE [numbexcep] (
    [numbexcep] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [numb] NVARCHAR(1),
    [numbh] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [pstem3] (
    [pstem3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [msaoristyp] NVARCHAR(2),
    [roword] INT
);
GO

CREATE TABLE [dualuk] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1ukcoln] INT,
    [ukwhere] NVARCHAR(100),
    [uk1uk] INT,
    [uk1dualuk] INT
);
GO

CREATE TABLE [cnstlem] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [uk1cnstp] INT,
    [prk1cnstl] INT
);
GO

CREATE TABLE [dhcfunc] (
    [dhcfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [syntagnam] NVARCHAR(22)
);
GO

CREATE TABLE [isn] (
    [drsen] INT,
    [isn] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxcat] (
    [lxcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [parsed] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [defdfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [catstruc] NVARCHAR(6),
    [catstrunam] NVARCHAR(22)
);
GO

CREATE TABLE [utf8indx] (
    [filnam] NVARCHAR(20),
    [col1] NVARCHAR(120),
    [col2] NVARCHAR(30),
    [utf8filnam] NVARCHAR(20),
    [path] NVARCHAR(100)
);
GO

CREATE TABLE [ppvstem] (
    [ppvstem] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [mscjug] (
    [mscjug] NVARCHAR(3),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mscjug6] NVARCHAR(6),
    [cnt] BIGINT,
    [mslemma] NVARCHAR(26),
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [augment] (
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1aug] INT,
    [comment] NVARCHAR(MAX),
    [augtyp] NVARCHAR(1)
);
GO

CREATE TABLE [ddattrib1] (
    [accrul1] INT,
    [isosyl] NVARCHAR(1),
    [ddcacctyp3] INT
);
GO

CREATE TABLE [filarea] (
    [filareanum] INT,
    [filarea] NVARCHAR(100)
);
GO

CREATE TABLE [lotyp] (
    [lotyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [example] (
    [bkchapvers] NVARCHAR(7),
    [example] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1exmpl] INT
);
GO

CREATE TABLE [backs] (
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT,
    [pct] INT,
    [uk1backs] INT
);
GO

CREATE TABLE [aphtyp] (
    [aphtyp] NVARCHAR(4),
    [cnt] BIGINT,
    [aphmposstr] NVARCHAR(4),
    [aphmtypstr] NVARCHAR(4),
    [roword] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vvfcoltype] (
    [vvtype] NVARCHAR(1),
    [fcoltype] NVARCHAR(2),
    [vvfcoltype] NVARCHAR(3),
    [vvfcoltypp] NVARCHAR(3),
    [roword] INT,
    [cnt] BIGINT,
    [coltyp] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1)
);
GO

CREATE TABLE [acctyps] (
    [acctyps] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [mdecl_eldecl] (
    [mdecl] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [cnt] BIGINT,
    [uk1emdecl] INT
);
GO

CREATE TABLE [cnsthier] (
    [cnstrow] INT,
    [cnstrow2] INT,
    [cnstrord] NVARCHAR(1),
    [prk1cnstrh] INT
);
GO

CREATE TABLE [casedernum] (
    [casedernum] INT,
    [casedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
GO

CREATE TABLE [epage] (
    [descrip1] NVARCHAR(120),
    [per] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [prk1epage] INT
);
GO

CREATE TABLE [cnstrules] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnstrule] INT,
    [uk1cnstp] INT
);
GO

CREATE TABLE [callset] (
    [callset] NVARCHAR(8),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [files] (
    [filename] NVARCHAR(30),
    [curdate] DATE,
    [comment] NVARCHAR(MAX),
    [ext] NVARCHAR(3),
    [systm] NVARCHAR(20),
    [filnam] NVARCHAR(20),
    [delstat] NVARCHAR(1)
);
GO

CREATE TABLE [nuacirreg] (
    [nuacirreg] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vmslextyp] (
    [vmslextyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
GO

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
GO

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
GO

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
GO

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
GO

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
GO

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
GO

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
GO

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
GO

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
GO

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
GO

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
GO

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
GO

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [fclass10] (
    [fclass10] NVARCHAR(1),
    [fclas10nam] NVARCHAR(20),
    [cat] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [const] (
    [const] INT,
    [desc1] NVARCHAR(80),
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10),
    [consttyp] INT
);
GO

CREATE TABLE [accinfltyp] (
    [accinfltyp] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [cnstoutlin] (
    [cnstrdescr] NVARCHAR(103),
    [cnstcnt] INT,
    [negcnt] INT,
    [cnstnum] INT,
    [lev] INT,
    [cnstrow] INT,
    [cnstrow2] INT,
    [ordfactor] NVARCHAR(9),
    [prk1cnstol] INT
);
GO

CREATE TABLE [cursr] (
    [cursrnam] NVARCHAR(40),
    [cursr] NVARCHAR(MAX),
    [descr] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [firstdate] DATE
);
GO

CREATE TABLE [nonnorm] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [nnsql] NVARCHAR(MAX),
    [fcolnum] INT
);
GO

CREATE TABLE [numbexcep] (
    [numbexcep] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [numb] NVARCHAR(1),
    [numbh] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [pstem3] (
    [pstem3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [msaoristyp] NVARCHAR(2),
    [roword] INT
);
GO

CREATE TABLE [dualuk] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1ukcoln] INT,
    [ukwhere] NVARCHAR(100),
    [uk1uk] INT,
    [uk1dualuk] INT
);
GO

CREATE TABLE [cnstlem] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [uk1cnstp] INT,
    [prk1cnstl] INT
);
GO

CREATE TABLE [dhcfunc] (
    [dhcfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [syntagnam] NVARCHAR(22)
);
GO

CREATE TABLE [isn] (
    [drsen] INT,
    [isn] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxcat] (
    [lxcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [parsed] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [defdfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [catstruc] NVARCHAR(6),
    [catstrunam] NVARCHAR(22)
);
GO

CREATE TABLE [utf8indx] (
    [filnam] NVARCHAR(20),
    [col1] NVARCHAR(120),
    [col2] NVARCHAR(30),
    [utf8filnam] NVARCHAR(20),
    [path] NVARCHAR(100)
);
GO

CREATE TABLE [ppvstem] (
    [ppvstem] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [mscjug] (
    [mscjug] NVARCHAR(3),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mscjug6] NVARCHAR(6),
    [cnt] BIGINT,
    [mslemma] NVARCHAR(26),
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [augment] (
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1aug] INT,
    [comment] NVARCHAR(MAX),
    [augtyp] NVARCHAR(1)
);
GO

CREATE TABLE [ddattrib1] (
    [accrul1] INT,
    [isosyl] NVARCHAR(1),
    [ddcacctyp3] INT
);
GO

CREATE TABLE [filarea] (
    [filareanum] INT,
    [filarea] NVARCHAR(100)
);
GO

CREATE TABLE [lotyp] (
    [lotyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [example] (
    [bkchapvers] NVARCHAR(7),
    [example] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1exmpl] INT
);
GO

CREATE TABLE [backs] (
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT,
    [pct] INT,
    [uk1backs] INT
);
GO

CREATE TABLE [aphtyp] (
    [aphtyp] NVARCHAR(4),
    [cnt] BIGINT,
    [aphmposstr] NVARCHAR(4),
    [aphmtypstr] NVARCHAR(4),
    [roword] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vvfcoltype] (
    [vvtype] NVARCHAR(1),
    [fcoltype] NVARCHAR(2),
    [vvfcoltype] NVARCHAR(3),
    [vvfcoltypp] NVARCHAR(3),
    [roword] INT,
    [cnt] BIGINT,
    [coltyp] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1)
);
GO

CREATE TABLE [acctyps] (
    [acctyps] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [mdecl_eldecl] (
    [mdecl] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [cnt] BIGINT,
    [uk1emdecl] INT
);
GO

CREATE TABLE [cnsthier] (
    [cnstrow] INT,
    [cnstrow2] INT,
    [cnstrord] NVARCHAR(1),
    [prk1cnstrh] INT
);
GO

CREATE TABLE [casedernum] (
    [casedernum] INT,
    [casedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
GO

CREATE TABLE [epage] (
    [descrip1] NVARCHAR(120),
    [per] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [prk1epage] INT
);
GO

CREATE TABLE [cnstrules] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnstrule] INT,
    [uk1cnstp] INT
);
GO

CREATE TABLE [callset] (
    [callset] NVARCHAR(8),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [files] (
    [filename] NVARCHAR(30),
    [curdate] DATE,
    [comment] NVARCHAR(MAX),
    [ext] NVARCHAR(3),
    [systm] NVARCHAR(20),
    [filnam] NVARCHAR(20),
    [delstat] NVARCHAR(1)
);
GO

CREATE TABLE [nuacirreg] (
    [nuacirreg] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vmslextyp] (
    [vmslextyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accents2] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
GO

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
GO

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
GO

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
GO

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
GO

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
GO

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
GO

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
GO

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
GO

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
GO

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
GO

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
GO

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
GO

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
-- SQL Server table creation script

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO
END
GO
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
GO

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
GO

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
GO

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
GO

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
GO

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
GO

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
GO

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
GO

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
GO

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
GO

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
GO

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
GO

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
GO

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [fclass10] (
    [fclass10] NVARCHAR(1),
    [fclas10nam] NVARCHAR(20),
    [cat] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [const] (
    [const] INT,
    [desc1] NVARCHAR(80),
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10),
    [consttyp] INT
);
GO

CREATE TABLE [accinfltyp] (
    [accinfltyp] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [cnstoutlin] (
    [cnstrdescr] NVARCHAR(103),
    [cnstcnt] INT,
    [negcnt] INT,
    [cnstnum] INT,
    [lev] INT,
    [cnstrow] INT,
    [cnstrow2] INT,
    [ordfactor] NVARCHAR(9),
    [prk1cnstol] INT
);
GO

CREATE TABLE [cursr] (
    [cursrnam] NVARCHAR(40),
    [cursr] NVARCHAR(MAX),
    [descr] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [firstdate] DATE
);
GO

CREATE TABLE [nonnorm] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [nnsql] NVARCHAR(MAX),
    [fcolnum] INT
);
GO

CREATE TABLE [numbexcep] (
    [numbexcep] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [numb] NVARCHAR(1),
    [numbh] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [pstem3] (
    [pstem3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [msaoristyp] NVARCHAR(2),
    [roword] INT
);
GO

CREATE TABLE [dualuk] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1ukcoln] INT,
    [ukwhere] NVARCHAR(100),
    [uk1uk] INT,
    [uk1dualuk] INT
);
GO

CREATE TABLE [cnstlem] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [uk1cnstp] INT,
    [prk1cnstl] INT
);
GO

CREATE TABLE [dhcfunc] (
    [dhcfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [syntagnam] NVARCHAR(22)
);
GO

CREATE TABLE [isn] (
    [drsen] INT,
    [isn] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxcat] (
    [lxcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [parsed] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [defdfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [catstruc] NVARCHAR(6),
    [catstrunam] NVARCHAR(22)
);
GO

CREATE TABLE [utf8indx] (
    [filnam] NVARCHAR(20),
    [col1] NVARCHAR(120),
    [col2] NVARCHAR(30),
    [utf8filnam] NVARCHAR(20),
    [path] NVARCHAR(100)
);
GO

CREATE TABLE [ppvstem] (
    [ppvstem] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [mscjug] (
    [mscjug] NVARCHAR(3),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mscjug6] NVARCHAR(6),
    [cnt] BIGINT,
    [mslemma] NVARCHAR(26),
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [augment] (
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1aug] INT,
    [comment] NVARCHAR(MAX),
    [augtyp] NVARCHAR(1)
);
GO

CREATE TABLE [ddattrib1] (
    [accrul1] INT,
    [isosyl] NVARCHAR(1),
    [ddcacctyp3] INT
);
GO

CREATE TABLE [filarea] (
    [filareanum] INT,
    [filarea] NVARCHAR(100)
);
GO

CREATE TABLE [lotyp] (
    [lotyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [example] (
    [bkchapvers] NVARCHAR(7),
    [example] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1exmpl] INT
);
GO

CREATE TABLE [backs] (
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT,
    [pct] INT,
    [uk1backs] INT
);
GO

CREATE TABLE [aphtyp] (
    [aphtyp] NVARCHAR(4),
    [cnt] BIGINT,
    [aphmposstr] NVARCHAR(4),
    [aphmtypstr] NVARCHAR(4),
    [roword] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vvfcoltype] (
    [vvtype] NVARCHAR(1),
    [fcoltype] NVARCHAR(2),
    [vvfcoltype] NVARCHAR(3),
    [vvfcoltypp] NVARCHAR(3),
    [roword] INT,
    [cnt] BIGINT,
    [coltyp] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1)
);
GO

CREATE TABLE [acctyps] (
    [acctyps] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [mdecl_eldecl] (
    [mdecl] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [cnt] BIGINT,
    [uk1emdecl] INT
);
GO

CREATE TABLE [cnsthier] (
    [cnstrow] INT,
    [cnstrow2] INT,
    [cnstrord] NVARCHAR(1),
    [prk1cnstrh] INT
);
GO

CREATE TABLE [casedernum] (
    [casedernum] INT,
    [casedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
GO

CREATE TABLE [epage] (
    [descrip1] NVARCHAR(120),
    [per] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [prk1epage] INT
);
GO

CREATE TABLE [cnstrules] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnstrule] INT,
    [uk1cnstp] INT
);
GO

CREATE TABLE [callset] (
    [callset] NVARCHAR(8),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [files] (
    [filename] NVARCHAR(30),
    [curdate] DATE,
    [comment] NVARCHAR(MAX),
    [ext] NVARCHAR(3),
    [systm] NVARCHAR(20),
    [filnam] NVARCHAR(20),
    [delstat] NVARCHAR(1)
);
GO

CREATE TABLE [nuacirreg] (
    [nuacirreg] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vmslextyp] (
    [vmslextyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

-- SQL Server table creation script

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO
END
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
GO

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
GO

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
GO

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
GO

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
GO

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
GO

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
GO

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
GO

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
GO

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
GO

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
GO

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
GO

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
GO

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [fclass10] (
    [fclass10] NVARCHAR(1),
    [fclas10nam] NVARCHAR(20),
    [cat] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [const] (
    [const] INT,
    [desc1] NVARCHAR(80),
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10),
    [consttyp] INT
);
GO

CREATE TABLE [accinfltyp] (
    [accinfltyp] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [cnstoutlin] (
    [cnstrdescr] NVARCHAR(103),
    [cnstcnt] INT,
    [negcnt] INT,
    [cnstnum] INT,
    [lev] INT,
    [cnstrow] INT,
    [cnstrow2] INT,
    [ordfactor] NVARCHAR(9),
    [prk1cnstol] INT
);
GO

CREATE TABLE [cursr] (
    [cursrnam] NVARCHAR(40),
    [cursr] NVARCHAR(MAX),
    [descr] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [firstdate] DATE
);
GO

CREATE TABLE [nonnorm] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [nnsql] NVARCHAR(MAX),
    [fcolnum] INT
);
GO

CREATE TABLE [numbexcep] (
    [numbexcep] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [numb] NVARCHAR(1),
    [numbh] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [pstem3] (
    [pstem3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [msaoristyp] NVARCHAR(2),
    [roword] INT
);
GO

CREATE TABLE [dualuk] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1ukcoln] INT,
    [ukwhere] NVARCHAR(100),
    [uk1uk] INT,
    [uk1dualuk] INT
);
GO

CREATE TABLE [cnstlem] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [uk1cnstp] INT,
    [prk1cnstl] INT
);
GO

CREATE TABLE [dhcfunc] (
    [dhcfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [syntagnam] NVARCHAR(22)
);
GO

CREATE TABLE [isn] (
    [drsen] INT,
    [isn] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxcat] (
    [lxcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [parsed] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [defdfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [catstruc] NVARCHAR(6),
    [catstrunam] NVARCHAR(22)
);
GO

CREATE TABLE [utf8indx] (
    [filnam] NVARCHAR(20),
    [col1] NVARCHAR(120),
    [col2] NVARCHAR(30),
    [utf8filnam] NVARCHAR(20),
    [path] NVARCHAR(100)
);
GO

CREATE TABLE [ppvstem] (
    [ppvstem] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [mscjug] (
    [mscjug] NVARCHAR(3),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mscjug6] NVARCHAR(6),
    [cnt] BIGINT,
    [mslemma] NVARCHAR(26),
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [augment] (
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1aug] INT,
    [comment] NVARCHAR(MAX),
    [augtyp] NVARCHAR(1)
);
GO

CREATE TABLE [ddattrib1] (
    [accrul1] INT,
    [isosyl] NVARCHAR(1),
    [ddcacctyp3] INT
);
GO

CREATE TABLE [filarea] (
    [filareanum] INT,
    [filarea] NVARCHAR(100)
);
GO

CREATE TABLE [lotyp] (
    [lotyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [example] (
    [bkchapvers] NVARCHAR(7),
    [example] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1exmpl] INT
);
GO

CREATE TABLE [backs] (
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT,
    [pct] INT,
    [uk1backs] INT
);
GO

CREATE TABLE [aphtyp] (
    [aphtyp] NVARCHAR(4),
    [cnt] BIGINT,
    [aphmposstr] NVARCHAR(4),
    [aphmtypstr] NVARCHAR(4),
    [roword] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vvfcoltype] (
    [vvtype] NVARCHAR(1),
    [fcoltype] NVARCHAR(2),
    [vvfcoltype] NVARCHAR(3),
    [vvfcoltypp] NVARCHAR(3),
    [roword] INT,
    [cnt] BIGINT,
    [coltyp] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1)
);
GO

CREATE TABLE [acctyps] (
    [acctyps] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [mdecl_eldecl] (
    [mdecl] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [cnt] BIGINT,
    [uk1emdecl] INT
);
GO

CREATE TABLE [cnsthier] (
    [cnstrow] INT,
    [cnstrow2] INT,
    [cnstrord] NVARCHAR(1),
    [prk1cnstrh] INT
);
GO

CREATE TABLE [casedernum] (
    [casedernum] INT,
    [casedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
GO

CREATE TABLE [epage] (
    [descrip1] NVARCHAR(120),
    [per] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [prk1epage] INT
);
GO

CREATE TABLE [cnstrules] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnstrule] INT,
    [uk1cnstp] INT
);
GO

CREATE TABLE [callset] (
    [callset] NVARCHAR(8),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [files] (
    [filename] NVARCHAR(30),
    [curdate] DATE,
    [comment] NVARCHAR(MAX),
    [ext] NVARCHAR(3),
    [systm] NVARCHAR(20),
    [filnam] NVARCHAR(20),
    [delstat] NVARCHAR(1)
);
GO

CREATE TABLE [nuacirreg] (
    [nuacirreg] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vmslextyp] (
    [vmslextyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
);
GO

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
-- SQL Server table creation script

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO
END
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
GO

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
GO

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
GO

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
GO

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
GO

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
GO

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
GO

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
GO

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
GO

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
GO

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
GO

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
GO

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
GO

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [fclass10] (
    [fclass10] NVARCHAR(1),
    [fclas10nam] NVARCHAR(20),
    [cat] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [const] (
    [const] INT,
    [desc1] NVARCHAR(80),
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10),
    [consttyp] INT
);
GO

CREATE TABLE [accinfltyp] (
    [accinfltyp] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [cnstoutlin] (
    [cnstrdescr] NVARCHAR(103),
    [cnstcnt] INT,
    [negcnt] INT,
    [cnstnum] INT,
    [lev] INT,
    [cnstrow] INT,
    [cnstrow2] INT,
    [ordfactor] NVARCHAR(9),
    [prk1cnstol] INT
);
GO

CREATE TABLE [cursr] (
    [cursrnam] NVARCHAR(40),
    [cursr] NVARCHAR(MAX),
    [descr] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [firstdate] DATE
);
GO

CREATE TABLE [nonnorm] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [nnsql] NVARCHAR(MAX),
    [fcolnum] INT
);
GO

CREATE TABLE [numbexcep] (
    [numbexcep] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [numb] NVARCHAR(1),
    [numbh] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [pstem3] (
    [pstem3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [msaoristyp] NVARCHAR(2),
    [roword] INT
);
GO

CREATE TABLE [dualuk] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1ukcoln] INT,
    [ukwhere] NVARCHAR(100),
    [uk1uk] INT,
    [uk1dualuk] INT
);
GO

CREATE TABLE [cnstlem] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [uk1cnstp] INT,
    [prk1cnstl] INT
);
GO

CREATE TABLE [dhcfunc] (
    [dhcfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [syntagnam] NVARCHAR(22)
);
GO

CREATE TABLE [isn] (
    [drsen] INT,
    [isn] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxcat] (
    [lxcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [parsed] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [defdfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [catstruc] NVARCHAR(6),
    [catstrunam] NVARCHAR(22)
);
GO

CREATE TABLE [utf8indx] (
    [filnam] NVARCHAR(20),
    [col1] NVARCHAR(120),
    [col2] NVARCHAR(30),
    [utf8filnam] NVARCHAR(20),
    [path] NVARCHAR(100)
);
GO

CREATE TABLE [ppvstem] (
    [ppvstem] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [mscjug] (
    [mscjug] NVARCHAR(3),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mscjug6] NVARCHAR(6),
    [cnt] BIGINT,
    [mslemma] NVARCHAR(26),
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [augment] (
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1aug] INT,
    [comment] NVARCHAR(MAX),
    [augtyp] NVARCHAR(1)
);
GO

CREATE TABLE [ddattrib1] (
    [accrul1] INT,
    [isosyl] NVARCHAR(1),
    [ddcacctyp3] INT
);
GO

CREATE TABLE [filarea] (
    [filareanum] INT,
    [filarea] NVARCHAR(100)
);
GO

CREATE TABLE [lotyp] (
    [lotyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [example] (
    [bkchapvers] NVARCHAR(7),
    [example] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1exmpl] INT
);
GO

CREATE TABLE [backs] (
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT,
    [pct] INT,
    [uk1backs] INT
);
GO

CREATE TABLE [aphtyp] (
    [aphtyp] NVARCHAR(4),
    [cnt] BIGINT,
    [aphmposstr] NVARCHAR(4),
    [aphmtypstr] NVARCHAR(4),
    [roword] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vvfcoltype] (
    [vvtype] NVARCHAR(1),
    [fcoltype] NVARCHAR(2),
    [vvfcoltype] NVARCHAR(3),
    [vvfcoltypp] NVARCHAR(3),
    [roword] INT,
    [cnt] BIGINT,
    [coltyp] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1)
);
GO

CREATE TABLE [acctyps] (
    [acctyps] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
GO

CREATE TABLE [mdecl_eldecl] (
    [mdecl] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [cnt] BIGINT,
    [uk1emdecl] INT
);
GO

CREATE TABLE [cnsthier] (
    [cnstrow] INT,
    [cnstrow2] INT,
    [cnstrord] NVARCHAR(1),
    [prk1cnstrh] INT
);
GO

CREATE TABLE [casedernum] (
    [casedernum] INT,
    [casedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
GO

CREATE TABLE [epage] (
    [descrip1] NVARCHAR(120),
    [per] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [prk1epage] INT
);
GO

CREATE TABLE [cnstrules] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnstrule] INT,
    [uk1cnstp] INT
);
GO

CREATE TABLE [callset] (
    [callset] NVARCHAR(8),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
GO

CREATE TABLE [files] (
    [filename] NVARCHAR(30),
    [curdate] DATE,
    [comment] NVARCHAR(MAX),
    [ext] NVARCHAR(3),
    [systm] NVARCHAR(20),
    [filnam] NVARCHAR(20),
    [delstat] NVARCHAR(1)
);
GO

CREATE TABLE [nuacirreg] (
    [nuacirreg] INT,
    [descr] NVARCHAR(80)
);
GO

CREATE TABLE [vmslextyp] (
-- SQL Server table creation script

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
GO

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
GO

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
GO

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
GO

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
GO

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
GO

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
GO

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
GO

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
GO

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
GO

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
GO

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
GO

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
GO

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
GO

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
GO

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
GO

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
GO

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
GO

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
GO

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
GO

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
GO

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
GO

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
GO

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
GO

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
GO

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
GO

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
GO

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
GO

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
GO

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
GO

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
GO

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
GO

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
GO

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
GO

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
GO

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
GO

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
GO

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
GO

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
GO

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
GO

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
GO

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
GO

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
GO

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
GO

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
GO

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
GO

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
GO

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
GO

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
GO

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
GO

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
GO

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
GO

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
GO

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
GO

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
GO

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
-- SQL Server table creation script

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rootnum')
BEGIN

CREATE TABLE [rootnum] (
    [rootnum] INT,
    [root] NVARCHAR(22)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'role')
BEGIN

CREATE TABLE [role] (
    [role] NVARCHAR(1),
    [rolename] NVARCHAR(20),
    [default] NVARCHAR(10),
    [inversion] NVARCHAR(10),
    [direction] NVARCHAR(30),
    [rcattyp] NVARCHAR(11),
    [rfunctyp] NVARCHAR(11)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualroot1')
BEGIN

CREATE TABLE [dualroot1] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramclas')
BEGIN

CREATE TABLE [gramclas] (
    [gramclas] NVARCHAR(1),
    [gclassname] NVARCHAR(20),
    [tclass] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dephdpairs')
BEGIN

CREATE TABLE [dephdpairs] (
    [pairnum] INT,
    [depwdnum] INT,
    [hdwdnum] INT,
    [prk1dephd] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu4')
BEGIN

CREATE TABLE [gamenu4] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [sqlnum] INT,
    [excep] INT,
    [gendexcep] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hierpair')
BEGIN

CREATE TABLE [hierpair] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [strucrn] INT,
    [relrank] INT,
    [prk1hierp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'redundcol')
BEGIN

CREATE TABLE [redundcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [fork] INT,
    [inhertyp2] NVARCHAR(1),
    [errcnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnt')
BEGIN

CREATE TABLE [cnt] (
    [colnam] NVARCHAR(10),
    [fromfil] NVARCHAR(20),
    [intofil] NVARCHAR(20),
    [wholesql] NVARCHAR(MAX),
    [cntprg] NVARCHAR(MAX),
    [colinfrom] BIT,
    [cntall] NVARCHAR(1),
    [cnttyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'discoursctrl')
BEGIN

CREATE TABLE [discoursctrl] (
    [lemprofil] NVARCHAR(23),
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [cnt] BIGINT,
    [min_recnum] INT,
    [max_recnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualfkeym')
BEGIN

CREATE TABLE [dualfkeym] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1dualfk] INT,
    [prk12fk] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcdomain')
BEGIN

CREATE TABLE [ptcdomain] (
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramsourc_over')
BEGIN

CREATE TABLE [gramsourc_over] (
    [source] NVARCHAR(5),
    [over] NVARCHAR(22),
    [under] NVARCHAR(22),
    [secret] NVARCHAR(1),
    [page] INT,
    [comment] NVARCHAR(MAX),
    [drcompat] NVARCHAR(1),
    [prk1gcov] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infctrl')
BEGIN

CREATE TABLE [infctrl] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'maintuk1')
BEGIN

CREATE TABLE [maintuk1] (
    [uk1colnam] NVARCHAR(10),
    [uk1sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [ukord] NVARCHAR(MAX),
    [ukindx] NVARCHAR(MAX),
    [uknum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'carap')
BEGIN

CREATE TABLE [carap] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [caraptyp3] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msvstemiw')
BEGIN

CREATE TABLE [msvstemiw] (
    [msvstemiw] NVARCHAR(3),
    [roword] INT,
    [descr] NVARCHAR(80),
    [msvtyp] NVARCHAR(3),
    [cjug1] NVARCHAR(10),
    [cjug3] NVARCHAR(3),
    [msvstemtps] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ddcacctyp3')
BEGIN

CREATE TABLE [ddcacctyp3] (
    [cacctyp3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [cnt] BIGINT,
    [accrul0] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'claustyp')
BEGIN

CREATE TABLE [claustyp] (
    [claustyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pairnum')
BEGIN

CREATE TABLE [pairnum] (
    [pairnum] INT,
    [pairnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'report2_lem_prepcase')
BEGIN

CREATE TABLE [report2_lem_prepcase] (
    [report2] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [prepcase] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'discourstrack')
BEGIN

CREATE TABLE [discourstrack] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [report] NVARCHAR(5),
    [word] NVARCHAR(20),
    [ctrl] NVARCHAR(23),
    [comment] NVARCHAR(MAX),
    [oti] NVARCHAR(10),
    [reason] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rchan')
BEGIN

CREATE TABLE [rchan] (
    [rchan] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlemmau')
BEGIN

CREATE TABLE [mlemmau] (
    [mlemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [lexartu] NVARCHAR(5),
    [mlemmau] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctyp')
BEGIN

CREATE TABLE [iacctyp] (
    [clitictype] NVARCHAR(1),
    [ipacctyp] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [accented] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [inflcnt] BIGINT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'policyidea')
BEGIN

CREATE TABLE [policyidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1polid] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organiz2')
BEGIN

CREATE TABLE [organiz2] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [prk1orgnz2] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'memos')
BEGIN

CREATE TABLE [memos] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [memofield] NVARCHAR(MAX),
    [ukcol1] NVARCHAR(10),
    [memonum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkeysqls')
BEGIN

CREATE TABLE [fkeysqls] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [uknum] INT,
    [errcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [uk1cfilfk] INT,
    [prk1fkeysq] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exweed')
BEGIN

CREATE TABLE [exweed] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [uk1exap] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctypduo')
BEGIN

CREATE TABLE [iacctypduo] (
    [iacctypduo] NVARCHAR(2),
    [iacctyp] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [accents2] NVARCHAR(2),
    [linkifgrav] NVARCHAR(1),
    [ipacctypdu] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nt2mstword')
BEGIN

CREATE TABLE [nt2mstword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [stdm] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2mst] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxsuffix')
BEGIN

CREATE TABLE [lxsuffix] (
    [lxsuffix] NVARCHAR(4)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'book')
BEGIN

CREATE TABLE [book] (
    [bkname] NVARCHAR(40),
    [bk] INT,
    [book] NVARCHAR(40),
    [bkabbrev1] NVARCHAR(2),
    [bkabbrev2] NVARCHAR(6),
    [lemid] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negrel')
BEGIN

CREATE TABLE [negrel] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreltyp2] NVARCHAR(1),
    [prk1negrel] INT,
    [negextra] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mv2neg5')
BEGIN

CREATE TABLE [mv2neg5] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mv2neg] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [class1] NVARCHAR(1),
    [mvptr1] INT,
    [mood2] NVARCHAR(1),
    [mvptr2] INT,
    [descrnu] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol')
BEGIN

CREATE TABLE [inheritcol] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [pcolnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1inher] INT,
    [fork] INT,
    [inhertyp] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvacoltype')
BEGIN

CREATE TABLE [vvacoltype] (
    [vvacoltype] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fktyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'multisubcoldef')
BEGIN

CREATE TABLE [multisubcoldef] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1mscd] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vpfcs')
BEGIN

CREATE TABLE [vpfcs] (
    [vptyp] NVARCHAR(1),
    [vpfcs] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocpath')
BEGIN

CREATE TABLE [tocpath] (
    [outdescr] NVARCHAR(148),
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [order2a] INT,
    [indenta] INT,
    [order2] INT,
    [indentb] INT,
    [prk1tocpth] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ukcolnam')
BEGIN

CREATE TABLE [ukcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [uknum] INT,
    [compord] INT,
    [uksourc] NVARCHAR(1),
    [uk1uk] INT,
    [fcolnum] INT,
    [uk1ukcoln] INT,
    [basicuk] NVARCHAR(1),
    [dens] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cjug_termin')
BEGIN

CREATE TABLE [cjug_termin] (
    [cjug] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [btype] NVARCHAR(2),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl3g] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [uk1cjugt] INT,
    [uk1btypdcl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'voic')
BEGIN

CREATE TABLE [voic] (
    [voic] NVARCHAR(1),
    [vdescr] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stdl')
BEGIN

CREATE TABLE [stdl] (
    [stdl] NVARCHAR(1),
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hlemlemgenappsem')
BEGIN

CREATE TABLE [hlemlemgenappsem] (
    [report] NVARCHAR(5),
    [hlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [cnt] BIGINT,
    [semfunc] NVARCHAR(5),
    [uk1hllrs] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nomclass')
BEGIN

CREATE TABLE [nomclass] (
    [nomclass] NVARCHAR(1),
    [nomclasnam] NVARCHAR(20),
    [openclose] NVARCHAR(1),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [osc] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acchain')
BEGIN

CREATE TABLE [acchain] (
    [acchain] INT,
    [acchainwds] BIGINT,
    [acccnt] INT,
    [acchaintpp] BIT,
    [acchaintpn] BIT,
    [acchaintpg] BIT,
    [acchaintpe] BIT,
    [acchaintp2] BIT,
    [acchaintpi] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'distrib')
BEGIN

CREATE TABLE [distrib] (
    [distrib] NVARCHAR(50),
    [distname] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [distribtyp] NVARCHAR(1),
    [prk1dist] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mstword')
BEGIN

CREATE TABLE [mstword] (
    [mstword] NVARCHAR(26)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportccdd')
BEGIN

CREATE TABLE [reportccdd] (
    [aclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [report] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [ehfunc] NVARCHAR(1),
    [uk1repcd] INT,
    [uk1repcc] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'semfunc')
BEGIN

CREATE TABLE [semfunc] (
    [semfunc] NVARCHAR(5),
    [semdescr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [specialuse] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'repset')
BEGIN

CREATE TABLE [repset] (
    [repset] NVARCHAR(5),
    [repsettyp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [lxdtrmtyp] INT,
    [repsetsql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'justreas_xref')
BEGIN

CREATE TABLE [justreas_xref] (
    [justreas] INT,
    [gntnum] INT,
    [prk1just] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'jstudy')
BEGIN

CREATE TABLE [jstudy] (
    [verse] NVARCHAR(7),
    [typ] NVARCHAR(20),
    [recnum] INT,
    [report] NVARCHAR(5),
    [complement] NVARCHAR(30),
    [cclass] NVARCHAR(1),
    [hdwd] NVARCHAR(23),
    [hclass] NVARCHAR(1),
    [hreport] NVARCHAR(5),
    [comparativ] NVARCHAR(23),
    [rclass] NVARCHAR(1),
    [rreport] NVARCHAR(5),
    [r2hdwd] NVARCHAR(23),
    [r2report] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocprgs')
BEGIN

CREATE TABLE [tocprgs] (
    [descr] NVARCHAR(80),
    [tocprg] NVARCHAR(MAX),
    [tocdim1] NVARCHAR(5),
    [tocdim2] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [prk1tocp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvcoltyp')
BEGIN

CREATE TABLE [vvcoltyp] (
    [vvcoltyp] NVARCHAR(2),
    [vvtype] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemopcaserepsem2')
BEGIN

CREATE TABLE [lemopcaserepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [case] NVARCHAR(1),
    [uk1lopcrs] INT,
    [min_gntnum] INT,
    [max_gntnum] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rtreehier')
BEGIN

CREATE TABLE [rtreehier] (
    [rtreenum] INT,
    [rtreenum2] INT,
    [rtreeord] NVARCHAR(1),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'comparsup')
BEGIN

CREATE TABLE [comparsup] (
    [comparsup] NVARCHAR(26),
    [positive] NVARCHAR(26)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dfunc')
BEGIN

CREATE TABLE [dfunc] (
    [dfunc] NVARCHAR(1),
    [dfuncnam] NVARCHAR(13),
    [osc] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [dstrucode] NVARCHAR(7),
    [dstrucname] NVARCHAR(22)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'caraptyp7s')
BEGIN

CREATE TABLE [caraptyp7s] (
    [caraptyp7s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fgacc')
BEGIN

CREATE TABLE [fgacc] (
    [fgacc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphmtyp')
BEGIN

CREATE TABLE [aphmtyp] (
    [aphmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'justtyp')
BEGIN

CREATE TABLE [justtyp] (
    [justtyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [codpolnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocstat')
BEGIN

CREATE TABLE [tocstat] (
    [curmode] INT,
    [order2] INT,
    [order2eb] INT,
    [indent] INT,
    [indentr] INT,
    [gramtag] INT,
    [cgntnum2] INT,
    [colnam] NVARCHAR(10),
    [atcnt] INT,
    [senpcnt] INT,
    [order2c] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uk')
BEGIN

CREATE TABLE [uk] (
    [filnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [ukcols] NVARCHAR(100),
    [cdxtag] NVARCHAR(10),
    [redundkey] NVARCHAR(1),
    [uksql] NVARCHAR(MAX),
    [errcnt] INT,
    [uk1uk] INT,
    [subfilnum] INT,
    [import] INT,
    [cdxexpr] NVARCHAR(140),
    [ordlist] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'strucstats')
BEGIN

CREATE TABLE [strucstats] (
    [gntnum] INT,
    [mnrec2] INT,
    [mxrec2] INT,
    [strucsiz] INT,
    [sctpattern] NVARCHAR(7),
    [sgapjust] INT,
    [hier] NVARCHAR(160),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'termin')
BEGIN

CREATE TABLE [termin] (
    [termin] NVARCHAR(12),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exapproved')
BEGIN

CREATE TABLE [exapproved] (
    [sqlnum] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX),
    [exrul] INT,
    [prk1exap] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'presaordifs')
BEGIN

CREATE TABLE [presaordifs] (
    [presaordif] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [mslemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [msvstemiw] NVARCHAR(3),
    [msvstemtyp] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [mslemma3] NVARCHAR(26),
    [ppmslemma3] NVARCHAR(26),
    [msvstemiw3] NVARCHAR(3),
    [msvstemtp3] NVARCHAR(1),
    [ppstemtyp3] NVARCHAR(1),
    [prk1pads] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3gp')
BEGIN

CREATE TABLE [subdecl3gp] (
    [subdecl3gp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllistp] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'termexcep')
BEGIN

CREATE TABLE [termexcep] (
    [termexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tclass')
BEGIN

CREATE TABLE [tclass] (
    [tclass] NVARCHAR(1),
    [tclassname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vpfcompon_xref')
BEGIN

CREATE TABLE [vpfcompon_xref] (
    [gntnum] INT,
    [dc1gntnum] INT,
    [vpfcompon] NVARCHAR(1),
    [vpfpos] INT,
    [prk1vpcomp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol3')
BEGIN

CREATE TABLE [inheritcol3] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g_ptcdomain')
BEGIN

CREATE TABLE [subdecl3g_ptcdomain] (
    [subdecl3gp] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [sdecl3gptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8m')
BEGIN

CREATE TABLE [utf8m] (
    [unicode] NVARCHAR(4),
    [utf8m] NVARCHAR(2),
    [utf8mhex] NVARCHAR(5),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [colat] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'col5valn1s')
BEGIN

CREATE TABLE [col5valn1s] (
    [gntnum] INT,
    [col5namn1] NVARCHAR(10),
    [col5valn1] INT,
    [prk1col5v] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dproto')
BEGIN

CREATE TABLE [dproto] (
    [dproto] NVARCHAR(20),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(24),
    [ssmpl] NVARCHAR(20),
    [ssupper] NVARCHAR(1),
    [dacc] NVARCHAR(2),
    [ddecl] NVARCHAR(1),
    [dpclas] NVARCHAR(1),
    [dsmplart] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exnone')
BEGIN

CREATE TABLE [exnone] (
    [sqlnum] INT,
    [reviewdate] DATE
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxacfpair')
BEGIN

CREATE TABLE [lxacfpair] (
    [lxacfpair] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tenses')
BEGIN

CREATE TABLE [tenses] (
    [tenses] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtypeacoltypefiluk')
BEGIN

CREATE TABLE [vvtypeacoltypefiluk] (
    [vvtype] NVARCHAR(1),
    [filuk] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'roword')
BEGIN

CREATE TABLE [roword] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msvtyp')
BEGIN

CREATE TABLE [msvtyp] (
    [msvtyp] NVARCHAR(3),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [roottyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp3')
BEGIN

CREATE TABLE [adjtyp3] (
    [adjtyp] NVARCHAR(1),
    [jdescr] NVARCHAR(100),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'findindx')
BEGIN

CREATE TABLE [findindx] (
    [findindx] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1fndx] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'li')
BEGIN

CREATE TABLE [li] (
    [li] NVARCHAR(2),
    [nreport] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [ds] NVARCHAR(1),
    [ds2] NVARCHAR(2),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'col5namn1')
BEGIN

CREATE TABLE [col5namn1] (
    [col5namn1] NVARCHAR(10),
    [longnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrow_cnstnum')
BEGIN

CREATE TABLE [cnstrow_cnstnum] (
    [cnstrow] INT,
    [cnstnum] INT,
    [prk1cnstro] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hcfuncset')
BEGIN

CREATE TABLE [hcfuncset] (
    [hcfuncset] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [roword] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tensmood')
BEGIN

CREATE TABLE [tensmood] (
    [tensmood] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'antpt')
BEGIN

CREATE TABLE [antpt] (
    [antpt] INT,
    [name] NVARCHAR(35),
    [lemprofil] NVARCHAR(23),
    [recnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu3')
BEGIN

CREATE TABLE [gamenu3] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [gendexcep1] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'discstruhd')
BEGIN

CREATE TABLE [discstruhd] (
    [discstruhd] INT,
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctypdub')
BEGIN

CREATE TABLE [iacctypdub] (
    [iacctypdub] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [linkbreak] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pirowtyp')
BEGIN

CREATE TABLE [pirowtyp] (
    [pmrep] INT,
    [stnst] NVARCHAR(1),
    [pirowtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldecl')
BEGIN

CREATE TABLE [eldecl] (
    [eldecl] NVARCHAR(2),
    [lxdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gcvers5stru')
BEGIN

CREATE TABLE [gcvers5stru] (
    [colnam] NVARCHAR(15),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [field_dec] INT,
    [recnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'entity')
BEGIN

CREATE TABLE [entity] (
    [entnum] INT,
    [enttypnum] INT,
    [entname] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [entdescr] NVARCHAR(120)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clclass9')
BEGIN

CREATE TABLE [clclass9] (
    [clclass9] NVARCHAR(1),
    [clclas9nam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fclass10')
BEGIN

CREATE TABLE [fclass10] (
    [fclass10] NVARCHAR(1),
    [fclas10nam] NVARCHAR(20),
    [cat] NVARCHAR(1),
    [clclass8] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'const')
BEGIN

CREATE TABLE [const] (
    [const] INT,
    [desc1] NVARCHAR(80),
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10),
    [consttyp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accinfltyp')
BEGIN

CREATE TABLE [accinfltyp] (
    [accinfltyp] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstoutlin')
BEGIN

CREATE TABLE [cnstoutlin] (
    [cnstrdescr] NVARCHAR(103),
    [cnstcnt] INT,
    [negcnt] INT,
    [cnstnum] INT,
    [lev] INT,
    [cnstrow] INT,
    [cnstrow2] INT,
    [ordfactor] NVARCHAR(9),
    [prk1cnstol] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cursr')
BEGIN

CREATE TABLE [cursr] (
    [cursrnam] NVARCHAR(40),
    [cursr] NVARCHAR(MAX),
    [descr] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [firstdate] DATE
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nonnorm')
BEGIN

CREATE TABLE [nonnorm] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [nnsql] NVARCHAR(MAX),
    [fcolnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'numbexcep')
BEGIN

CREATE TABLE [numbexcep] (
    [numbexcep] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [numb] NVARCHAR(1),
    [numbh] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pstem3')
BEGIN

CREATE TABLE [pstem3] (
    [pstem3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [msaoristyp] NVARCHAR(2),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualuk')
BEGIN

CREATE TABLE [dualuk] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [uk1ukcoln] INT,
    [ukwhere] NVARCHAR(100),
    [uk1uk] INT,
    [uk1dualuk] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstlem')
BEGIN

CREATE TABLE [cnstlem] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [uk1cnstp] INT,
    [prk1cnstl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dhcfunc')
BEGIN

CREATE TABLE [dhcfunc] (
    [dhcfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [syntagnam] NVARCHAR(22)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'isn')
BEGIN

CREATE TABLE [isn] (
    [drsen] INT,
    [isn] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxcat')
BEGIN

CREATE TABLE [lxcat] (
    [lxcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [parsed] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [defdfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [catstruc] NVARCHAR(6),
    [catstrunam] NVARCHAR(22)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8indx')
BEGIN

CREATE TABLE [utf8indx] (
    [filnam] NVARCHAR(20),
    [col1] NVARCHAR(120),
    [col2] NVARCHAR(30),
    [utf8filnam] NVARCHAR(20),
    [path] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppvstem')
BEGIN

CREATE TABLE [ppvstem] (
    [ppvstem] NVARCHAR(22),
    [root] NVARCHAR(22)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mscjug')
BEGIN

CREATE TABLE [mscjug] (
    [mscjug] NVARCHAR(3),
    [miw] NVARCHAR(1),
    [aorcjug] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mscjug6] NVARCHAR(6),
    [cnt] BIGINT,
    [mslemma] NVARCHAR(26),
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'augment')
BEGIN

CREATE TABLE [augment] (
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1aug] INT,
    [comment] NVARCHAR(MAX),
    [augtyp] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ddattrib1')
BEGIN

CREATE TABLE [ddattrib1] (
    [accrul1] INT,
    [isosyl] NVARCHAR(1),
    [ddcacctyp3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filarea')
BEGIN

CREATE TABLE [filarea] (
    [filareanum] INT,
    [filarea] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lotyp')
BEGIN

CREATE TABLE [lotyp] (
    [lotyp] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'example')
BEGIN

CREATE TABLE [example] (
    [bkchapvers] NVARCHAR(7),
    [example] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1exmpl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'backs')
BEGIN

CREATE TABLE [backs] (
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT,
    [pct] INT,
    [uk1backs] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphtyp')
BEGIN

CREATE TABLE [aphtyp] (
    [aphtyp] NVARCHAR(4),
    [cnt] BIGINT,
    [aphmposstr] NVARCHAR(4),
    [aphmtypstr] NVARCHAR(4),
    [roword] INT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvfcoltype')
BEGIN

CREATE TABLE [vvfcoltype] (
    [vvtype] NVARCHAR(1),
    [fcoltype] NVARCHAR(2),
    [vvfcoltype] NVARCHAR(3),
    [vvfcoltypp] NVARCHAR(3),
    [roword] INT,
    [cnt] BIGINT,
    [coltyp] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acctyps')
BEGIN

CREATE TABLE [acctyps] (
    [acctyps] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mdecl_eldecl')
BEGIN

CREATE TABLE [mdecl_eldecl] (
    [mdecl] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [cnt] BIGINT,
    [uk1emdecl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnsthier')
BEGIN

CREATE TABLE [cnsthier] (
    [cnstrow] INT,
    [cnstrow2] INT,
    [cnstrord] NVARCHAR(1),
    [prk1cnstrh] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'casedernum')
BEGIN

CREATE TABLE [casedernum] (
    [casedernum] INT,
    [casedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'epage')
BEGIN

CREATE TABLE [epage] (
    [descrip1] NVARCHAR(120),
    [per] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [prk1epage] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrules')
BEGIN

CREATE TABLE [cnstrules] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnstrule] INT,
    [uk1cnstp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'callset')
BEGIN

CREATE TABLE [callset] (
    [callset] NVARCHAR(8),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'files')
BEGIN

CREATE TABLE [files] (
    [filename] NVARCHAR(30),
    [curdate] DATE,
    [comment] NVARCHAR(MAX),
    [ext] NVARCHAR(3),
    [systm] NVARCHAR(20),
    [filnam] NVARCHAR(20),
    [delstat] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nuacirreg')
BEGIN

CREATE TABLE [nuacirreg] (
    [nuacirreg] INT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vmslextyp')
BEGIN

CREATE TABLE [vmslextyp] (
    [vmslextyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [vsslextyp] NVARCHAR(7),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemlem')
BEGIN

CREATE TABLE [lemlem] (
    [lemh] NVARCHAR(23),
    [lemd] NVARCHAR(23),
    [classd] NVARCHAR(1),
    [cased] NVARCHAR(1),
    [report] NVARCHAR(5),
    [report2] NVARCHAR(5),
    [lltyp] NVARCHAR(1),
    [llcode] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verslist')
BEGIN

CREATE TABLE [verslist] (
    [bkvers] NVARCHAR(13),
    [senp] INT,
    [periodcmpl] NVARCHAR(1),
    [refcmpl] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btermindet')
BEGIN

CREATE TABLE [btermindet] (
    [btermindet] NVARCHAR(8),
    [subdecl] NVARCHAR(2),
    [btype] NVARCHAR(2),
    [numb] NVARCHAR(1),
    [case] NVARCHAR(1),
    [backexcep] NVARCHAR(1),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [back] NVARCHAR(10),
    [uk1subdt] INT,
    [btype2] NVARCHAR(4),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subfilnum')
BEGIN

CREATE TABLE [subfilnum] (
    [filnam] NVARCHAR(20),
    [ukwhere] NVARCHAR(100),
    [subfilnum] INT,
    [sdescr] NVARCHAR(80),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphtyp1')
BEGIN

CREATE TABLE [aphtyp1] (
    [aphtyp1] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramcord_change')
BEGIN

CREATE TABLE [gramcord_change] (
    [verse] NVARCHAR(7),
    [gntnum] INT,
    [seq] INT,
    [chfield] NVARCHAR(30),
    [oldval] NVARCHAR(10),
    [newval] NVARCHAR(10),
    [lemma] NVARCHAR(26),
    [lemma1] NVARCHAR(26),
    [chjustif] NVARCHAR(MAX),
    [errororig] NVARCHAR(1),
    [accch] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nt2stword')
BEGIN

CREATE TABLE [nt2stword] (
    [ntword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [lstword] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [uk1nt2st] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'conjunct')
BEGIN

CREATE TABLE [conjunct] (
    [gntnum] INT,
    [kaigrp] INT,
    [asynd] NVARCHAR(1),
    [conjtyp2] NVARCHAR(1),
    [gntnumk] INT,
    [conjneg] NVARCHAR(1),
    [gntnumn] INT,
    [negjunct] NVARCHAR(1),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organizoutlin')
BEGIN

CREATE TABLE [organizoutlin] (
    [ordfactor] NVARCHAR(9),
    [oodescr] NVARCHAR(103),
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [topvaln] INT,
    [topvalc] NVARCHAR(26),
    [oonum] BIGINT,
    [oodescr2] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fktyp')
BEGIN

CREATE TABLE [fktyp] (
    [fktyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxprefix')
BEGIN

CREATE TABLE [lxprefix] (
    [lxprefix] NVARCHAR(12)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colvaln2')
BEGIN

CREATE TABLE [colvaln2] (
    [colnam] NVARCHAR(30),
    [valn2] INT,
    [vn2descr] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'claurep')
BEGIN

CREATE TABLE [claurep] (
    [claurep] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [claustyp] NVARCHAR(5),
    [report] NVARCHAR(5),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp')
BEGIN

CREATE TABLE [adjtyp] (
    [adjtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'astyp')
BEGIN

CREATE TABLE [astyp] (
    [roword] INT,
    [astyp] NVARCHAR(5),
    [astyp1] NVARCHAR(3),
    [asmposstr] NVARCHAR(5),
    [cnt] BIGINT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'classes')
BEGIN

CREATE TABLE [classes] (
    [classes] NVARCHAR(8),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstnen')
BEGIN

CREATE TABLE [cnstnen] (
    [cnstnentyp] NVARCHAR(1),
    [cnstnp] INT,
    [cnstgrp] INT,
    [gntnum] INT,
    [egntnum] INT,
    [cnstnendis] NVARCHAR(1),
    [iftyp] NVARCHAR(1),
    [negmorul] NVARCHAR(1),
    [periodcmpl] NVARCHAR(1),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ccnext')
BEGIN

CREATE TABLE [ccnext] (
    [cc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filnam')
BEGIN

CREATE TABLE [filnam] (
    [filnam] NVARCHAR(20),
    [descr] NVARCHAR(80),
    [fcnum] INT,
    [delstat] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [prg] NVARCHAR(20),
    [import] INT,
    [filtyp] NVARCHAR(1),
    [cnt] BIGINT,
    [initerm] NVARCHAR(1),
    [filordcol] NVARCHAR(10),
    [filordtyp] NVARCHAR(4),
    [filordsql] NVARCHAR(MAX),
    [focomment] NVARCHAR(MAX),
    [uknum] INT,
    [rochain] INT,
    [rolink] INT,
    [distribtyp] NVARCHAR(1),
    [dens] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpart5')
BEGIN

CREATE TABLE [cnstpart5] (
    [cnstnum] INT,
    [cnstgrp] INT,
    [cnstpart] NVARCHAR(1),
    [gntnum] INT,
    [uk1cnstp] INT,
    [prk1cnst5] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'logosnaerr')
BEGIN

CREATE TABLE [logosnaerr] (
    [gntnum] INT,
    [bkchapvers] NVARCHAR(7),
    [word] NVARCHAR(20),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'slexeme')
BEGIN

CREATE TABLE [slexeme] (
    [slemprofil] NVARCHAR(23),
    [lexart] NVARCHAR(2)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdeclgnd')
BEGIN

CREATE TABLE [mlxdeclgnd] (
    [mlxdecl] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [mlxdeclgnd] NVARCHAR(3),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filordtyp')
BEGIN

CREATE TABLE [filordtyp] (
    [filordtyp1] NVARCHAR(1),
    [filordtyp] NVARCHAR(4),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrhist')
BEGIN

CREATE TABLE [scrhist] (
    [scrnum] INT,
    [scrdatime] DATETIME
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppt')
BEGIN

CREATE TABLE [ppt] (
    [ppt] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexart')
BEGIN

CREATE TABLE [lexart] (
    [lexart] NVARCHAR(4),
    [ladescr] NVARCHAR(40),
    [gend] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [mword] NVARCHAR(26),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'predtyp2')
BEGIN

CREATE TABLE [predtyp2] (
    [predtyp2] INT,
    [linkv] NVARCHAR(1),
    [truepass] NVARCHAR(1),
    [predtyp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [acdfunc] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sylw')
BEGIN

CREATE TABLE [sylw] (
    [sylword] NVARCHAR(30),
    [mword] NVARCHAR(26),
    [sylw] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'entkey')
BEGIN

CREATE TABLE [entkey] (
    [entnum] INT,
    [filnam] NVARCHAR(30),
    [keynum] INT,
    [colnam] NVARCHAR(30),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'imarkerxr')
BEGIN

CREATE TABLE [imarkerxr] (
    [imarkerxr] INT,
    [imarker] INT,
    [mgntnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mslemmau')
BEGIN

CREATE TABLE [mslemmau] (
    [mslemma] NVARCHAR(26),
    [msart] NVARCHAR(2),
    [msartu] NVARCHAR(5),
    [mslemmau] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol2')
BEGIN

CREATE TABLE [inheritcol2] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [emptyval] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxproto')
BEGIN

CREATE TABLE [lxproto] (
    [lxproto] NVARCHAR(20),
    [lxupper] NVARCHAR(1),
    [lxacc] NVARCHAR(2),
    [lsmplart] NVARCHAR(2),
    [lsmpllclas] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppslemmau')
BEGIN

CREATE TABLE [ppslemmau] (
    [ppslemma] NVARCHAR(26),
    [ppslemmau] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'astyp2')
BEGIN

CREATE TABLE [astyp2] (
    [astyp2] NVARCHAR(4),
    [astyp1] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [roword] INT,
    [asmposstr2] NVARCHAR(4)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pcfcolnam')
BEGIN

CREATE TABLE [pcfcolnam] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [uknum] INT,
    [inst] INT,
    [compord] INT,
    [pcolnam] NVARCHAR(10),
    [ccolnam] NVARCHAR(10),
    [redund] INT,
    [mkcolcnt] BIGINT,
    [cwhere] NVARCHAR(100),
    [pwhere] NVARCHAR(100),
    [roword4] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kaigrp')
BEGIN

CREATE TABLE [kaigrp] (
    [kaigrp] INT,
    [kairep] NVARCHAR(5),
    [hdptr] INT,
    [hdptr2] INT,
    [cnt] BIGINT,
    [negjunct] NVARCHAR(1),
    [kaigrptyp] NVARCHAR(1),
    [distl] BIT,
    [uk1pkg] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'issues')
BEGIN

CREATE TABLE [issues] (
    [recnum] INT,
    [issue] NVARCHAR(80),
    [verse] NVARCHAR(8),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kernels')
BEGIN

CREATE TABLE [kernels] (
    [kgntnum] INT,
    [kernel] NVARCHAR(MAX),
    [bkchapvers] NVARCHAR(7)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bkchap')
BEGIN

CREATE TABLE [bkchap] (
    [bk] INT,
    [bkchap] NVARCHAR(4),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'okey')
BEGIN

CREATE TABLE [okey] (
    [filnam] NVARCHAR(30),
    [uknum] INT,
    [approved] INT,
    [alias] NVARCHAR(30),
    [colnam] NVARCHAR(30),
    [compord] INT,
    [colnam2] NVARCHAR(30),
    [colnam3] NVARCHAR(30),
    [colnam4] NVARCHAR(30),
    [colnam5] NVARCHAR(30)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcolnam')
BEGIN

CREATE TABLE [fcolnam] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [fckeytyp] NVARCHAR(1),
    [fktyp] NVARCHAR(1),
    [delstat] NVARCHAR(1),
    [colorig] NVARCHAR(1),
    [ccf] INT,
    [autopopula] NVARCHAR(20),
    [validatprg] NVARCHAR(20),
    [comment] NVARCHAR(MAX),
    [emptyval] NVARCHAR(1),
    [fcolnum] INT,
    [filuk] NVARCHAR(1),
    [inhertyp] NVARCHAR(1),
    [emptyname] NVARCHAR(50)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntscope')
BEGIN

CREATE TABLE [gntscope] (
    [gntscope] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT,
    [gntscosql1] NVARCHAR(MAX),
    [gntscosql2] NVARCHAR(MAX),
    [nobuild] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sgapjust')
BEGIN

CREATE TABLE [sgapjust] (
    [sgapjust] INT,
    [sgaptyp] NVARCHAR(40),
    [sctrtyp] NVARCHAR(1),
    [cntwhole] INT,
    [cntdet] INT,
    [pct] INT,
    [realgap] NVARCHAR(1),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'viewunion')
BEGIN

CREATE TABLE [viewunion] (
    [viewunion] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphmtyppos')
BEGIN

CREATE TABLE [aphmtyppos] (
    [aphmpos] NVARCHAR(1),
    [aphmtyppos] NVARCHAR(1),
    [aphmtyp] NVARCHAR(1),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldecl_classgend')
BEGIN

CREATE TABLE [eldecl_classgend] (
    [eldecl] NVARCHAR(2),
    [class] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1declcg] INT,
    [mlxdeclgnd] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntagtyp')
BEGIN

CREATE TABLE [syntagtyp] (
    [syntagtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ancpair')
BEGIN

CREATE TABLE [ancpair] (
    [desfilnam] NVARCHAR(20),
    [ancfilnam] NVARCHAR(20),
    [uk1anc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'case')
BEGIN

CREATE TABLE [case] (
    [case] NVARCHAR(1),
    [casename] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'husc')
BEGIN

CREATE TABLE [husc] (
    [husc] NVARCHAR(2),
    [usctyp] NVARCHAR(1),
    [hlxcat] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [fragment] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'instanc')
BEGIN

CREATE TABLE [instanc] (
    [iword] NVARCHAR(23),
    [pars7] NVARCHAR(7),
    [ssmpl] NVARCHAR(20),
    [lemprofil] NVARCHAR(23),
    [lexart] NVARCHAR(2),
    [decl] NVARCHAR(1),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [pers] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [ptclemma] NVARCHAR(20),
    [lxprefix] NVARCHAR(12),
    [lxsuffix] NVARCHAR(4),
    [cjug] NVARCHAR(1),
    [origspel] NVARCHAR(20),
    [prefix] NVARCHAR(16),
    [trunk] NVARCHAR(24),
    [back] NVARCHAR(10),
    [termin] NVARCHAR(12),
    [postcomp] NVARCHAR(8),
    [ptrunk] NVARCHAR(22),
    [pplemma] NVARCHAR(20),
    [upper] NVARCHAR(1),
    [foreign] NVARCHAR(1),
    [cacctyp] NVARCHAR(1),
    [wlen] INT,
    [inflc] NVARCHAR(34),
    [iword2] NVARCHAR(23),
    [eldecl] NVARCHAR(2),
    [subdecl] NVARCHAR(1),
    [jsubst] NVARCHAR(1),
    [btype] NVARCHAR(2),
    [bgend] NVARCHAR(1),
    [secjug] NVARCHAR(1),
    [secptrunk] NVARCHAR(1),
    [iacc] NVARCHAR(3),
    [termexcep] NVARCHAR(1),
    [class] NVARCHAR(1),
    [aug] NVARCHAR(1),
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [secaug] NVARCHAR(1),
    [vslemma] NVARCHAR(20),
    [vslemmavar] NVARCHAR(1),
    [typ13lx] NVARCHAR(3),
    [typ13] NVARCHAR(3),
    [lxcjug] NVARCHAR(3),
    [iwordu] NVARCHAR(42),
    [ptcacc] NVARCHAR(2),
    [ssacc] NVARCHAR(2),
    [ptcsacc] NVARCHAR(2),
    [ssart] NVARCHAR(2),
    [sslclass] NVARCHAR(1),
    [ssupper] NVARCHAR(1),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [mlemma] NVARCHAR(23),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1),
    [mdecl] NVARCHAR(2),
    [ppacc] NVARCHAR(2),
    [ppsmpl] NVARCHAR(20),
    [ppsacc] NVARCHAR(2),
    [lxclass] NVARCHAR(1),
    [dbtype] NVARCHAR(2),
    [dtrunk] NVARCHAR(22),
    [ptcslemma] NVARCHAR(20),
    [lexartu] NVARCHAR(5),
    [lemu] NVARCHAR(42),
    [nonindic] NVARCHAR(3),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvrlabltyp')
BEGIN

CREATE TABLE [vvrlabltyp] (
    [vvrlabltp1] NVARCHAR(1),
    [vvrlabltyp] NVARCHAR(1),
    [descrip] NVARCHAR(120),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'claustypobs')
BEGIN

CREATE TABLE [claustypobs] (
    [recnum] INT,
    [report] NVARCHAR(5),
    [rchan] NVARCHAR(1),
    [upfunc] NVARCHAR(1),
    [unit] NVARCHAR(5),
    [phras2] NVARCHAR(5),
    [voic] NVARCHAR(1),
    [vt] NVARCHAR(1),
    [lemprofil] NVARCHAR(23),
    [depend] INT,
    [class] NVARCHAR(1),
    [suptr] INT,
    [oc] NVARCHAR(5),
    [oclass] NVARCHAR(1),
    [pn] NVARCHAR(5),
    [pclass] NVARCHAR(1),
    [do] NVARCHAR(5),
    [dclass] NVARCHAR(1),
    [dreport2] NVARCHAR(5),
    [adverb] NVARCHAR(1),
    [io] NVARCHAR(1),
    [clapredtp1] NVARCHAR(1),
    [clapredtyp] NVARCHAR(2),
    [perif] NVARCHAR(1),
    [subj] NVARCHAR(1),
    [hrecnum] INT,
    [hreport] NVARCHAR(5),
    [hlemprofil] NVARCHAR(23),
    [hunit] NVARCHAR(5),
    [clapred] NVARCHAR(75),
    [unit1] NVARCHAR(5),
    [recnuma] INT,
    [ftord] INT,
    [subrecnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'anclin')
BEGIN

CREATE TABLE [anclin] (
    [anclin] INT,
    [gens] INT,
    [desfilnam] NVARCHAR(20),
    [ancfilnam] NVARCHAR(20),
    [dscntminus] NVARCHAR(1),
    [anctminus] NVARCHAR(1),
    [pivots] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reltyp')
BEGIN

CREATE TABLE [reltyp] (
    [reltyp] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'attrscale')
BEGIN

CREATE TABLE [attrscale] (
    [attrscale] INT,
    [atsdescr] NVARCHAR(120),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphmpos')
BEGIN

CREATE TABLE [aphmpos] (
    [aphmpos] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemrepsem2')
BEGIN

CREATE TABLE [lemrepsem2] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [cnt] BIGINT,
    [uk1lrs2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpmast')
BEGIN

CREATE TABLE [cnstpmast] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [cnstord] INT,
    [grel] NVARCHAR(5),
    [report] NVARCHAR(5),
    [ndescr] NVARCHAR(80),
    [optreq] NVARCHAR(1),
    [leadpart] NVARCHAR(1),
    [rowordin] INT,
    [comment] NVARCHAR(MAX),
    [regensql] NVARCHAR(MAX),
    [exconjunct] NVARCHAR(1),
    [parttyp] NVARCHAR(2),
    [wdsperpart] NVARCHAR(1),
    [lxclass] NVARCHAR(1),
    [class] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [claustyp] NVARCHAR(5),
    [uniqgntnum] BIT,
    [case] NVARCHAR(1),
    [altreport] NVARCHAR(1),
    [altlem] NVARCHAR(1),
    [negellip] NVARCHAR(1),
    [kaigrpreq] NVARCHAR(1),
    [negmorul] NVARCHAR(1),
    [negallsom] NVARCHAR(1),
    [cnsttrigrs] NVARCHAR(MAX),
    [cnt] BIGINT,
    [negredo] NVARCHAR(1),
    [uk1cnstp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvcoltype')
BEGIN

CREATE TABLE [vvcoltype] (
    [vvtype] NVARCHAR(1),
    [coltype] NVARCHAR(3),
    [vvcoltype] NVARCHAR(4),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl_classgend')
BEGIN

CREATE TABLE [mlxdecl_classgend] (
    [mlxdecl] NVARCHAR(2),
    [class] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [mlxdeclcg] NVARCHAR(4),
    [mlxdeclgnd] NVARCHAR(3),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol4')
BEGIN

CREATE TABLE [inheritcol4] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fkey1col] INT,
    [fk2] NVARCHAR(10),
    [pfilnam2] NVARCHAR(20),
    [puk2] NVARCHAR(10),
    [fk3] NVARCHAR(10),
    [pfilnam3] NVARCHAR(20),
    [puk3] NVARCHAR(10),
    [pcolnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'enttyp')
BEGIN

CREATE TABLE [enttyp] (
    [enttypnum] INT,
    [enttypname] NVARCHAR(30),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srootms')
BEGIN

CREATE TABLE [srootms] (
    [root] NVARCHAR(22),
    [mslemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [srootnum] INT,
    [rsrootnum] NVARCHAR(1),
    [rmspsr] INT,
    [rsrpms] INT,
    [srootmsnum] INT,
    [srootcmpl] NVARCHAR(1),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negreplem')
BEGIN

CREATE TABLE [negreplem] (
    [negtyp] NVARCHAR(1),
    [report] NVARCHAR(5),
    [lemprofil] NVARCHAR(23),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hfuncpol')
BEGIN

CREATE TABLE [hfuncpol] (
    [hfuncpol] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [wholesql] NVARCHAR(MAX),
    [convord] NVARCHAR(1),
    [hfuncset] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'replicens')
BEGIN

CREATE TABLE [replicens] (
    [filnam] NVARCHAR(30),
    [colnam] NVARCHAR(30),
    [report] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accsylshft')
BEGIN

CREATE TABLE [accsylshft] (
    [acccat] INT,
    [accsylshft] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [isosyl] NVARCHAR(1),
    [shift] INT,
    [retent] BIT,
    [reces2] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negreln')
BEGIN

CREATE TABLE [negreln] (
    [gntnum] INT,
    [negreltyp] NVARCHAR(1),
    [neghd] INT,
    [negreli] NVARCHAR(1),
    [prk1negrln] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'root')
BEGIN

CREATE TABLE [root] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22),
    [comment] NVARCHAR(MAX),
    [rootcmpl] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'latclass')
BEGIN

CREATE TABLE [latclass] (
    [latclass] NVARCHAR(1),
    [latinname] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [decld] NVARCHAR(1),
    [cjugv] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g_classgend')
BEGIN

CREATE TABLE [subdecl3g_classgend] (
    [subdecl3g] NVARCHAR(2),
    [class] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [subdeclcg] NVARCHAR(4),
    [subdecl3gn] NVARCHAR(3),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nstreas')
BEGIN

CREATE TABLE [nstreas] (
    [nstreas] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [stdm] NVARCHAR(1),
    [termexcep] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accruled')
BEGIN

CREATE TABLE [accruled] (
    [accrul0d] INT,
    [accruled] INT,
    [descr] NVARCHAR(80),
    [ddcacctyp3] INT,
    [gntcnt] BIGINT,
    [inflcnt] BIGINT,
    [gntpct] INT,
    [inflpct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mjstructyp_lxclass')
BEGIN

CREATE TABLE [mjstructyp_lxclass] (
    [acdfunc] NVARCHAR(1),
    [lxclass] NVARCHAR(1),
    [mjstructyp] NVARCHAR(2),
    [prk1mjsp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wstat')
BEGIN

CREATE TABLE [wstat] (
    [wstatnum] INT,
    [wstat] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refnam')
BEGIN

CREATE TABLE [refnam] (
    [min_verse] NVARCHAR(7),
    [lemma] NVARCHAR(26),
    [refid] INT,
    [cnt] BIGINT,
    [ppt] NVARCHAR(1),
    [greekord] NVARCHAR(23),
    [upper] NVARCHAR(1),
    [linstcnt] NVARCHAR(1),
    [hinstcnt] NVARCHAR(1),
    [homonym] NVARCHAR(1),
    [synonymcod] NVARCHAR(1),
    [lemid] INT,
    [dsrc] NVARCHAR(26),
    [dptr] INT,
    [dptr2] INT,
    [drel] NVARCHAR(5),
    [dphrase] NVARCHAR(50),
    [comment] NVARCHAR(MAX),
    [discipl_br] NVARCHAR(1),
    [lexart] NVARCHAR(4),
    [uk1lex] INT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramsourc_def')
BEGIN

CREATE TABLE [gramsourc_def] (
    [source] NVARCHAR(5),
    [gterm] NVARCHAR(80),
    [gterm_def] NVARCHAR(MAX),
    [page] INT,
    [drcompat] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [prk1gsdef] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxcjugo')
BEGIN

CREATE TABLE [lxcjugo] (
    [lxproto] NVARCHAR(20),
    [lxcjug] NVARCHAR(3),
    [lxcjugo] NVARCHAR(6),
    [typ13lx] NVARCHAR(3),
    [c1] NVARCHAR(1),
    [c2] NVARCHAR(1),
    [c3] NVARCHAR(1),
    [c4] NVARCHAR(1),
    [c5] NVARCHAR(1),
    [c6] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chapdrsen')
BEGIN

CREATE TABLE [chapdrsen] (
    [drsen] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppproto')
BEGIN

CREATE TABLE [ppproto] (
    [ssmpl] NVARCHAR(20),
    [ppart] NVARCHAR(1),
    [ptrunk] NVARCHAR(22),
    [cjug] NVARCHAR(1),
    [ppproto] NVARCHAR(20),
    [typ13lx] NVARCHAR(3),
    [typ13] NVARCHAR(3),
    [secptrunk] NVARCHAR(1),
    [secjug] NVARCHAR(1),
    [lxcjug] NVARCHAR(3),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [ssacc] NVARCHAR(2)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'usctyp')
BEGIN

CREATE TABLE [usctyp] (
    [usctyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chapperiod')
BEGIN

CREATE TABLE [chapperiod] (
    [bk] INT,
    [chap] NVARCHAR(4),
    [period] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'declhdwd')
BEGIN

CREATE TABLE [declhdwd] (
    [lxprefix] NVARCHAR(12),
    [ptcslemma] NVARCHAR(20),
    [lxsuffix] NVARCHAR(4),
    [lexart] NVARCHAR(2),
    [upper] NVARCHAR(1),
    [declhdwd] NVARCHAR(20),
    [lemprofil] NVARCHAR(23),
    [ssmpl] NVARCHAR(20),
    [class] NVARCHAR(1),
    [eldecl] NVARCHAR(2),
    [prefix] NVARCHAR(16),
    [trunk] NVARCHAR(24),
    [ppart] NVARCHAR(1),
    [pparthdwd] NVARCHAR(20),
    [ptrunk] NVARCHAR(22),
    [btype] NVARCHAR(2),
    [declacc] NVARCHAR(2),
    [nonindic] NVARCHAR(3),
    [ssacc] NVARCHAR(2),
    [dacc] NVARCHAR(2),
    [dpclas] NVARCHAR(1),
    [ddecl] NVARCHAR(1),
    [ssart] NVARCHAR(2),
    [sslclass] NVARCHAR(1),
    [ssupper] NVARCHAR(1),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [mlemma] NVARCHAR(23),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1),
    [mdecl] NVARCHAR(2),
    [ppacc] NVARCHAR(2),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstn')
BEGIN

CREATE TABLE [cnstn] (
    [cnstn0] INT,
    [cnstn] INT,
    [descr] NVARCHAR(80),
    [cnstkai] NVARCHAR(1),
    [cnstnsql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [sencmpl] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'imarker')
BEGIN

CREATE TABLE [imarker] (
    [imarker] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstn5')
BEGIN

CREATE TABLE [cnstn5] (
    [cnstnp] INT,
    [cnstgrp] INT,
    [gntnum] INT,
    [prk1cnstnp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'osc')
BEGIN

CREATE TABLE [osc] (
    [osc] NVARCHAR(1),
    [oscname] NVARCHAR(12),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infoutline')
BEGIN

CREATE TABLE [infoutline] (
    [report] NVARCHAR(5),
    [typ] INT,
    [typ2] INT,
    [descr] NVARCHAR(40),
    [descr2] NVARCHAR(70),
    [dnfunc1] NVARCHAR(1),
    [upfunc1] NVARCHAR(1),
    [rchan1] NVARCHAR(1),
    [cnt1] BIGINT,
    [art1] NVARCHAR(1),
    [case1] NVARCHAR(3)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'versrep')
BEGIN

CREATE TABLE [versrep] (
    [senp] INT,
    [bkvers] NVARCHAR(13),
    [grel] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [report] NVARCHAR(5),
    [rcnt_in_se] BIGINT,
    [descr] NVARCHAR(80),
    [rcnt_cmple] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dustyp')
BEGIN

CREATE TABLE [dustyp] (
    [dustyp] NVARCHAR(1),
    [cnt] BIGINT,
    [dustypnam] NVARCHAR(20),
    [conversion] NVARCHAR(1),
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxrepdtrm2')
BEGIN

CREATE TABLE [lxrepdtrm2] (
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [repset] NVARCHAR(5),
    [lxdtrmtyp] INT,
    [lxdtrmtyp2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqltyp')
BEGIN

CREATE TABLE [sqltyp] (
    [sqltyp] INT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sclaustyp')
BEGIN

CREATE TABLE [sclaustyp] (
    [sclaustyp] NVARCHAR(5),
    [class] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exrul')
BEGIN

CREATE TABLE [exrul] (
    [exrul] INT,
    [exrulo] NVARCHAR(1),
    [exrulnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asctyp')
BEGIN

CREATE TABLE [asctyp] (
    [acfpair] NVARCHAR(2),
    [asmtyppos] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1asctyp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'internetdefinitions')
BEGIN

CREATE TABLE [internetdefinitions] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1idef] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dbfcol')
BEGIN

CREATE TABLE [dbfcol] (
    [filname] NVARCHAR(30),
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [fildate] DATE,
    [filnum] INT,
    [colnum] INT,
    [recnum] INT,
    [systm] NVARCHAR(20)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gc2')
BEGIN

CREATE TABLE [gc2] (
    [bk] INT,
    [sen3] INT,
    [clau] INT,
    [wd] INT,
    [bkchapvers] NVARCHAR(7),
    [typ] NVARCHAR(1),
    [typ2] NVARCHAR(1),
    [word] NVARCHAR(20),
    [lemma1] NVARCHAR(26),
    [gramclas1] NVARCHAR(1),
    [gmorphtag] NVARCHAR(8),
    [pars71] NVARCHAR(7),
    [seq] INT,
    [longbrac] NVARCHAR(1),
    [wdpuncnumo] INT,
    [seq1] INT,
    [qtyp] NVARCHAR(1),
    [seq2] INT,
    [seqi] NVARCHAR(1),
    [seqg] NVARCHAR(1),
    [seqa] INT,
    [fgacc1] NVARCHAR(1),
    [breather] NVARCHAR(1),
    [gcacc] NVARCHAR(1),
    [gcaccpos] NVARCHAR(1),
    [isubpos] NVARCHAR(1),
    [cap] NVARCHAR(1),
    [gcelision] NVARCHAR(1),
    [diaerpos] NVARCHAR(1),
    [gcaccpos2] NVARCHAR(1),
    [isubpos2] NVARCHAR(1),
    [prontyp1] NVARCHAR(1),
    [prontyp2] NVARCHAR(1),
    [uk1diac] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfcolconst')
BEGIN

CREATE TABLE [tocfcolconst] (
    [colnam] NVARCHAR(30),
    [val1] NVARCHAR(5),
    [const] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tmpfilnam')
BEGIN

CREATE TABLE [tmpfilnam] (
    [tmpfilnam] NVARCHAR(20),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codes')
BEGIN

CREATE TABLE [codes] (
    [colnam] NVARCHAR(10),
    [code] NVARCHAR(1),
    [descr100] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [valord] INT,
    [cntincol] BIGINT,
    [pctincol] INT,
    [prk1codes] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vpfcord')
BEGIN

CREATE TABLE [vpfcord] (
    [vpfcord] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [vpfcs] NVARCHAR(6),
    [cnt] BIGINT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nstwords')
BEGIN

CREATE TABLE [nstwords] (
    [nstword] NVARCHAR(26),
    [stword] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1nstw] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systcol')
BEGIN

CREATE TABLE [systcol] (
    [systcol] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [coltopic] NVARCHAR(1),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msaoristyp')
BEGIN

CREATE TABLE [msaoristyp] (
    [msaoristyp] NVARCHAR(2),
    [aoristtyp] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gend')
BEGIN

CREATE TABLE [gend] (
    [gend] NVARCHAR(1),
    [gname] NVARCHAR(10),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sslemmau')
BEGIN

CREATE TABLE [sslemmau] (
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(2),
    [ssartu] NVARCHAR(5),
    [sslemmau] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rcase')
BEGIN

CREATE TABLE [rcase] (
    [rcase] NVARCHAR(1),
    [rcasedescr] NVARCHAR(60),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clasclass')
BEGIN

CREATE TABLE [clasclass] (
    [clasclass] NVARCHAR(1),
    [clsclasnam] NVARCHAR(20),
    [thraxclass] NVARCHAR(1),
    [latclass] NVARCHAR(1),
    [gramclas] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8p')
BEGIN

CREATE TABLE [utf8p] (
    [unicode] NVARCHAR(4),
    [utf8p] NVARCHAR(3),
    [utf8phex] NVARCHAR(8),
    [upper] NVARCHAR(1),
    [gclet] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [breather] NVARCHAR(1),
    [iotasub] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [cd1] INT,
    [cd2] INT,
    [cd3] INT,
    [colat] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'conjtyp')
BEGIN

CREATE TABLE [conjtyp] (
    [conjtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT,
    [conjtyp1] NVARCHAR(1),
    [conjfuncs] NVARCHAR(4)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wwrel')
BEGIN

CREATE TABLE [wwrel] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [grpcolnam] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [wwreltyp] NVARCHAR(1),
    [roword] INT,
    [fcolnum] INT,
    [comment] NVARCHAR(MAX),
    [wwrelsql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmaold')
BEGIN

CREATE TABLE [lemmaold] (
    [lemma] NVARCHAR(26),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clitics')
BEGIN

CREATE TABLE [clitics] (
    [iacctyp] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [mlemma] NVARCHAR(26),
    [lstword] NVARCHAR(26),
    [mword] NVARCHAR(26),
    [cacctyp] NVARCHAR(1),
    [acctype] NVARCHAR(1),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organiz')
BEGIN

CREATE TABLE [organiz] (
    [topicnum] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'slemprofil')
BEGIN

CREATE TABLE [slemprofil] (
    [slemprofil] NVARCHAR(23)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subset')
BEGIN

CREATE TABLE [subset] (
    [filnam] NVARCHAR(30),
    [colnam] NVARCHAR(30),
    [subcolnam] NVARCHAR(30),
    [where] NVARCHAR(50)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxconstr')
BEGIN

CREATE TABLE [syntxconstr] (
    [prgnum] INT,
    [constrnum] INT,
    [constraint] NVARCHAR(50),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'senp2just')
BEGIN

CREATE TABLE [senp2just] (
    [senp2just] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'source')
BEGIN

CREATE TABLE [source] (
    [source] NVARCHAR(5),
    [source_def] NVARCHAR(120),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstgnt')
BEGIN

CREATE TABLE [cnstgnt] (
    [lead] NVARCHAR(1),
    [cnstrow] INT,
    [sentence] INT,
    [kaigrp1] INT,
    [bkchapvers] NVARCHAR(7),
    [word] NVARCHAR(20),
    [lemma] NVARCHAR(26),
    [class] NVARCHAR(1),
    [gntnum] INT,
    [hdptr] INT,
    [report] NVARCHAR(5),
    [report2] NVARCHAR(5),
    [grel] NVARCHAR(5),
    [grel2] NVARCHAR(5),
    [claustyp] NVARCHAR(5),
    [phras2] NVARCHAR(5),
    [fragment] NVARCHAR(1),
    [semfunc] NVARCHAR(5),
    [argum] NVARCHAR(1),
    [mclauftyp] NVARCHAR(1),
    [bk] INT,
    [senp] INT,
    [period] INT,
    [kaigrp] INT,
    [distlhd] NVARCHAR(1),
    [distldep] NVARCHAR(1),
    [rptr] INT,
    [srcptr] INT,
    [refrel] NVARCHAR(5),
    [anaclass] NVARCHAR(1),
    [srcclass] NVARCHAR(1),
    [osrcclass] NVARCHAR(1),
    [osrcptr] INT,
    [osrc] NVARCHAR(26),
    [derel] NVARCHAR(5),
    [drel] NVARCHAR(5),
    [dsrc] NVARCHAR(26),
    [eptr] INT,
    [erel] NVARCHAR(5),
    [esrc] NVARCHAR(26),
    [emos] INT,
    [eref] NVARCHAR(1),
    [isrc] NVARCHAR(26),
    [refadv] INT,
    [restrptr] INT,
    [autopt] NVARCHAR(3),
    [mengrp] INT,
    [somegrp] INT,
    [eqptr] INT,
    [qnot] NVARCHAR(1),
    [eqptr2] INT,
    [ipers] NVARCHAR(10),
    [ipersalt] NVARCHAR(15),
    [predtyp2] INT,
    [chiefpd] INT,
    [ellips] NVARCHAR(1),
    [point2] INT,
    [point3] INT,
    [eljust] NVARCHAR(5),
    [seq] INT,
    [longbrac] NVARCHAR(1),
    [rn] INT,
    [gntnum2] INT,
    [gntnum3] INT,
    [tgntnum] INT,
    [ogntnum] INT,
    [gend] NVARCHAR(1),
    [gendder] NVARCHAR(1),
    [gendexcep] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [numbder] NVARCHAR(1),
    [numbexcep] NVARCHAR(1),
    [case] NVARCHAR(1),
    [caseder] NVARCHAR(1),
    [casedernum] INT,
    [casexcep] NVARCHAR(1),
    [casegov] NVARCHAR(1),
    [pers] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [tv] NVARCHAR(2),
    [mood] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [truepass] NVARCHAR(1),
    [lxclass] NVARCHAR(1),
    [lxcat] NVARCHAR(1),
    [hclass] NVARCHAR(1),
    [hlxcat] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [negptr] INT,
    [negcptr] INT,
    [negcptr2] INT,
    [negjunct] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [fpair] NVARCHAR(2),
    [acfpair] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [hcfuncset] NVARCHAR(2),
    [aphmtyppos] NVARCHAR(1),
    [aphtyp] NVARCHAR(4),
    [art] NVARCHAR(1),
    [artp] NVARCHAR(1),
    [cmprtyp] NVARCHAR(1),
    [gunitaryv] BIT,
    [marker] NVARCHAR(1),
    [mfptr] INT,
    [periodcmpl] NVARCHAR(1),
    [refcmpl] NVARCHAR(1),
    [attrscale] INT,
    [srcptr2] INT,
    [attrsjust] NVARCHAR(1),
    [pnsjust] NVARCHAR(1),
    [tisjust] NVARCHAR(1),
    [moodjust] NVARCHAR(1),
    [lexart] NVARCHAR(4),
    [interrog] NVARCHAR(1),
    [intimlev] NVARCHAR(1),
    [wdpunctstr] INT,
    [punctstr] NVARCHAR(3),
    [mjstructyp] NVARCHAR(2),
    [structyp] NVARCHAR(5),
    [lxstructyp] NVARCHAR(5),
    [lxacfpair] NVARCHAR(3),
    [husc] NVARCHAR(2),
    [hcusc] NVARCHAR(3),
    [dusc] NVARCHAR(2),
    [uscpair] NVARCHAR(4),
    [is] INT,
    [iscompon] INT,
    [unit] INT,
    [unitrn] INT,
    [sect] INT,
    [senrn] INT,
    [colonseg] INT,
    [cluster] INT,
    [mvlev] INT,
    [clauslev] INT,
    [rank] INT,
    [sibrn] INT,
    [sectinis] INT,
    [isrn] INT,
    [mvptr] INT,
    [mcptr] INT,
    [asynd] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(4),
    [clitic] NVARCHAR(1),
    [accrul] INT,
    [accrul2] NVARCHAR(1),
    [ntword] NVARCHAR(26),
    [cnsttriggr] INT,
    [sen] INT,
    [senpq] INT,
    [depcnt] INT,
    [represol2] INT,
    [svcord] NVARCHAR(4),
    [vpfcord] NVARCHAR(6),
    [prepprfx] NVARCHAR(1),
    [ppto] NVARCHAR(1),
    [pptoex] NVARCHAR(1),
    [reflex] NVARCHAR(1),
    [uk1lex] INT,
    [uk1repcc] INT,
    [uk1ssmpl] INT,
    [uk1pi] INT,
    [uk1repsem] INT,
    [uk1deriv3] INT,
    [uk1lgovop] INT,
    [uk1ppla] INT,
    [uk1lrs] INT,
    [uk1hlrs] INT,
    [setnum] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'errsummar')
BEGIN

CREATE TABLE [errsummar] (
    [tbl] NVARCHAR(50),
    [cnt] BIGINT,
    [sqlnum] INT,
    [callpgm] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inflection')
BEGIN

CREATE TABLE [inflection] (
    [parshdwd] NVARCHAR(23),
    [lexart] NVARCHAR(2),
    [iword2] NVARCHAR(23),
    [iprofil] NVARCHAR(6),
    [isyntmorph] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [gend2] NVARCHAR(1),
    [gend3] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype1')
BEGIN

CREATE TABLE [vvtype1] (
    [vvtype1] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verse')
BEGIN

CREATE TABLE [verse] (
    [bkchap] NVARCHAR(4),
    [verse] NVARCHAR(7)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refcode')
BEGIN

CREATE TABLE [refcode] (
    [refcode] INT,
    [comment] NVARCHAR(100),
    [comment2] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btypeldecl')
BEGIN

CREATE TABLE [btypeldecl] (
    [btype] NVARCHAR(2),
    [eldecl] NVARCHAR(2),
    [class] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1btypel] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uslinkagset')
BEGIN

CREATE TABLE [uslinkagset] (
    [fcnt] INT,
    [cat] NVARCHAR(1),
    [flinkagset] NVARCHAR(3),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxerr')
BEGIN

CREATE TABLE [syntxerr] (
    [sqlnum] INT,
    [gntnum] INT,
    [excep1] NVARCHAR(5),
    [excep2] NVARCHAR(5),
    [sqlerr] BIT,
    [prk1sntxer] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mjpote')
BEGIN

CREATE TABLE [mjpote] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [mjpotetyp] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wstrack')
BEGIN

CREATE TABLE [wstrack] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [lemma] NVARCHAR(26),
    [comment] NVARCHAR(MAX),
    [linkv] NVARCHAR(1),
    [ellips] NVARCHAR(1),
    [class] NVARCHAR(1),
    [rn] INT,
    [periodcmpl] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxrel')
BEGIN

CREATE TABLE [syntxrel] (
    [rulnum] INT,
    [sqlnum] INT,
    [overnums] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'attrsjust')
BEGIN

CREATE TABLE [attrsjust] (
    [acdfunc] NVARCHAR(1),
    [attrsjust] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpoloutlin')
BEGIN

CREATE TABLE [codpoloutlin] (
    [cord] NVARCHAR(9),
    [lev] INT,
    [hcodpolnum] INT,
    [codpolnum] INT,
    [poldescr] NVARCHAR(100),
    [sqlnum] INT,
    [into] NVARCHAR(50),
    [validate] NVARCHAR(1),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acclemmas')
BEGIN

CREATE TABLE [acclemmas] (
    [mword] NVARCHAR(26),
    [acclemma] NVARCHAR(26),
    [mlemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [accmart] NVARCHAR(4),
    [cacctyp] NVARCHAR(1),
    [ls] NVARCHAR(10),
    [accent] NVARCHAR(1),
    [mslemma] NVARCHAR(26),
    [cls] NVARCHAR(11),
    [reces] NVARCHAR(1),
    [sylword] NVARCHAR(30),
    [mlemml] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modruloutlin')
BEGIN

CREATE TABLE [modruloutlin] (
    [hmodrownum] INT,
    [modrownum] INT,
    [mrord] NVARCHAR(9),
    [lev] INT,
    [modruldesc] NVARCHAR(100),
    [mrordlet] NVARCHAR(1),
    [mrordnum] INT,
    [comment] NVARCHAR(MAX),
    [rulnum] INT,
    [modrul] INT,
    [modrulmod] INT,
    [modrowtyp] NVARCHAR(1),
    [sqlnum] INT,
    [samplsiz] INT,
    [exccnt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltype')
BEGIN

CREATE TABLE [coltype] (
    [coltype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [coltyp] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnsttriggr')
BEGIN

CREATE TABLE [cnsttriggr] (
    [cnsttriggr] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wordu2')
BEGIN

CREATE TABLE [wordu2] (
    [verse] NVARCHAR(7),
    [word] NVARCHAR(20),
    [lemma] NVARCHAR(26),
    [class] NVARCHAR(1),
    [recnum] INT,
    [stword] NVARCHAR(26),
    [cword] NVARCHAR(26),
    [wordu2] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cls')
BEGIN

CREATE TABLE [cls] (
    [cls] NVARCHAR(11),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'grel')
BEGIN

CREATE TABLE [grel] (
    [grel] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [grel1] NVARCHAR(5),
    [roword] INT,
    [grelsql] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [grelincl] NVARCHAR(MAX),
    [grelexcl] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [inf] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [reqartic] BIT,
    [reqarticp] BIT,
    [reqsartic] BIT,
    [reqsarticp] BIT,
    [ord] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'csmpl')
BEGIN

CREATE TABLE [csmpl] (
    [csmpl] NVARCHAR(20),
    [cacc] NVARCHAR(2),
    [lxproto] NVARCHAR(20),
    [lxacc] NVARCHAR(2),
    [typ13lx] NVARCHAR(3),
    [lxcjug] NVARCHAR(3)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mensigned')
BEGIN

CREATE TABLE [mensigned] (
    [mencnst] NVARCHAR(1),
    [mensigned] INT,
    [mensign] INT,
    [mengrp] INT,
    [aox] NVARCHAR(1),
    [mdx] NVARCHAR(1),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kaigrpnotes')
BEGIN

CREATE TABLE [kaigrpnotes] (
    [kaityp] NVARCHAR(1),
    [shardinf] INT,
    [kaisub] INT,
    [cnt] BIGINT,
    [sumkaigrp] BIGINT,
    [descr] NVARCHAR(100),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'articular')
BEGIN

CREATE TABLE [articular] (
    [art] NVARCHAR(1),
    [artp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [articular] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uscpair')
BEGIN

CREATE TABLE [uscpair] (
    [uscpair] NVARCHAR(4),
    [lxcat] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [fpair] NVARCHAR(2),
    [hlxcat] NVARCHAR(1),
    [dusc] NVARCHAR(2),
    [husc] NVARCHAR(2),
    [cnt] BIGINT,
    [roword3] INT,
    [pct] INT,
    [usctyp] NVARCHAR(1),
    [husctyp] NVARCHAR(1),
    [fragment] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldecl_pars_termin')
BEGIN

CREATE TABLE [eldecl_pars_termin] (
    [eldecl] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [numb] NVARCHAR(1),
    [case] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [cnt] BIGINT,
    [pct] INT,
    [uk1ept] INT,
    [uk1subdt] INT,
    [mlxdeclgnd] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxclass')
BEGIN

CREATE TABLE [lxclass] (
    [lxclass] NVARCHAR(1),
    [lxclassnam] NVARCHAR(30),
    [lxcat] NVARCHAR(1),
    [gramclas] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [lxclastruc] NVARCHAR(7),
    [lxclasprnm] NVARCHAR(28)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dual_dnfunc')
BEGIN

CREATE TABLE [dual_dnfunc] (
    [dnfunc1] NVARCHAR(1),
    [dnfunc2] NVARCHAR(1),
    [cnt] BIGINT,
    [min_suptr] INT,
    [max_suptr] INT,
    [min_report] NVARCHAR(5),
    [max_report] NVARCHAR(5),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocmenu')
BEGIN

CREATE TABLE [tocmenu] (
    [tocmenu] NVARCHAR(MAX),
    [tocmenunum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvuk')
BEGIN

CREATE TABLE [vvuk] (
    [filnam] NVARCHAR(30),
    [colnam] NVARCHAR(30),
    [uknum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pars71')
BEGIN

CREATE TABLE [pars71] (
    [pars71] NVARCHAR(7),
    [parsclass] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [pers] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'correl_3verb_classif')
BEGIN

CREATE TABLE [correl_3verb_classif] (
    [msvstemiw] NVARCHAR(3),
    [presaordif] NVARCHAR(2),
    [mscjug] NVARCHAR(3),
    [mssmpcnt] BIGINT,
    [occur] BIGINT,
    [correl] DECIMAL,
    [prim] BIT,
    [prk1c3vc] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'roots')
BEGIN

CREATE TABLE [roots] (
    [root] NVARCHAR(22),
    [mslemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [rootnum] INT,
    [uk1roots] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpolsqlnum')
BEGIN

CREATE TABLE [codpolsqlnum] (
    [codpolnum] INT,
    [sqlnum] INT,
    [prk1cpolsq] INT,
    [comment] NVARCHAR(MAX),
    [primcodpol] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramtag_attrib')
BEGIN

CREATE TABLE [gramtag_attrib] (
    [colnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmast')
BEGIN

CREATE TABLE [lemmast] (
    [lemprofil] NVARCHAR(23),
    [upfunc] NVARCHAR(1),
    [class] NVARCHAR(1),
    [secrtyp] NVARCHAR(1),
    [secrtypreq] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [r2hdwdkind] NVARCHAR(10),
    [xxpostpos] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'typ')
BEGIN

CREATE TABLE [typ] (
    [typ] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exrepderiv')
BEGIN

CREATE TABLE [exrepderiv] (
    [gntnum] INT,
    [exderivtyp] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrulexcep')
BEGIN

CREATE TABLE [accrulexcep] (
    [accrul0] INT,
    [accrule] INT,
    [accrul] INT,
    [descr] NVARCHAR(80),
    [dfltreces] NVARCHAR(1),
    [accsql] NVARCHAR(MAX),
    [labelar07] NVARCHAR(MAX),
    [exaccrul] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvempty')
BEGIN

CREATE TABLE [vvempty] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [ewhere] NVARCHAR(150),
    [scope] NVARCHAR(150),
    [comment] NVARCHAR(MAX),
    [scopesql] NVARCHAR(MAX),
    [condet] NVARCHAR(1),
    [ewherrcnt] INT,
    [scoperrcnt] INT,
    [fcolnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bitrans_reports')
BEGIN

CREATE TABLE [bitrans_reports] (
    [report] NVARCHAR(5),
    [btreport] NVARCHAR(5),
    [cnt] BIGINT,
    [prk1btr] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acccat')
BEGIN

CREATE TABLE [acccat] (
    [acccsect] INT,
    [acccat] INT,
    [descr] NVARCHAR(80),
    [acccatsql] NVARCHAR(MAX),
    [inflcnt] BIGINT,
    [gntcnt] BIGINT,
    [inflpct] DECIMAL(4,1),
    [gntpct] DECIMAL(4,1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'just')
BEGIN

CREATE TABLE [just] (
    [justcode] NVARCHAR(1),
    [colnam] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [termtyp] NVARCHAR(1),
    [codpolnum] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nomen')
BEGIN

CREATE TABLE [nomen] (
    [lemprofil] NVARCHAR(23),
    [ppt] NVARCHAR(1),
    [class1] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [class] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [cnt] BIGINT,
    [scnt] BIGINT,
    [jcnt] BIGINT,
    [pnjcnt] BIGINT,
    [bcnt] BIGINT,
    [gcnt] BIGINT,
    [typ1] NVARCHAR(20),
    [typ2] NVARCHAR(1),
    [substpct] INT,
    [cmplpct] INT,
    [gramclas1] NVARCHAR(1),
    [gramclas2] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [gend2] NVARCHAR(1),
    [cat1] NVARCHAR(1),
    [lemma] NVARCHAR(22),
    [lexdif] NVARCHAR(1),
    [lemprofil2] NVARCHAR(23),
    [parshdwd] NVARCHAR(23),
    [parshdwd2] NVARCHAR(23),
    [nounadj] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'namesearch')
BEGIN

CREATE TABLE [namesearch] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [fcolnum] INT,
    [namekey] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mslxdecl_mlxdecl')
BEGIN

CREATE TABLE [mslxdecl_mlxdecl] (
    [mslxdecl] NVARCHAR(2),
    [mlxdecl] NVARCHAR(2),
    [cnt] BIGINT,
    [mlemcnt] INT,
    [uk1mslxmlx] INT,
    [ambig2] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcslemmau')
BEGIN

CREATE TABLE [ptcslemmau] (
    [ptcslemma] NVARCHAR(26),
    [ptcslemmau] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systcol_xref')
BEGIN

CREATE TABLE [systcol_xref] (
    [systcol] NVARCHAR(10),
    [psystcol] NVARCHAR(10),
    [prk1scx] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exruls')
BEGIN

CREATE TABLE [exruls] (
    [exrul] NVARCHAR(1),
    [exrulnam] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [sqlnum] INT,
    [uk1exrul] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ddattrib')
BEGIN

CREATE TABLE [ddattrib] (
    [accclass] INT,
    [isosyl] NVARCHAR(1),
    [isomorphic] BIT,
    [lcacctyp] NVARCHAR(1),
    [accrote] BIT,
    [syncopat] BIT,
    [prmitv2] NVARCHAR(1),
    [cacctyp] NVARCHAR(1),
    [edcomp] BIT,
    [case2] NVARCHAR(1),
    [ult2] NVARCHAR(1),
    [cnt] BIGINT,
    [max_sylcnt] INT,
    [accsylshft] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stparsedinfl')
BEGIN

CREATE TABLE [stparsedinfl] (
    [stword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [sslemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(2),
    [ppart] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [pers] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [ptclemma] NVARCHAR(26),
    [lxprefix] NVARCHAR(12),
    [lxsuffix] NVARCHAR(4),
    [cjug] NVARCHAR(1),
    [trunk] NVARCHAR(24),
    [ptrunk] NVARCHAR(22),
    [pplemma] NVARCHAR(26),
    [upper] NVARCHAR(1),
    [btype] NVARCHAR(2),
    [secptrunk] NVARCHAR(1),
    [aug] NVARCHAR(1),
    [vslemma] NVARCHAR(20),
    [vslemmavar] NVARCHAR(1),
    [typ13lx] NVARCHAR(3),
    [typ13] NVARCHAR(3),
    [lxcjug] NVARCHAR(3),
    [ssart] NVARCHAR(2),
    [sslxclass] NVARCHAR(1),
    [mslemma] NVARCHAR(26),
    [mlemma] NVARCHAR(26),
    [msart] NVARCHAR(2),
    [msdecl] NVARCHAR(1),
    [mdecl] NVARCHAR(2),
    [ppslemma] NVARCHAR(26),
    [lxclass] NVARCHAR(1),
    [dbtype] NVARCHAR(2),
    [dtrunk] NVARCHAR(22),
    [ptcslemma] NVARCHAR(26)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parsedinfl')
BEGIN

CREATE TABLE [parsedinfl] (
    [mword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [mlemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [stdm] NVARCHAR(1),
    [stdl] NVARCHAR(1),
    [nstreas] NVARCHAR(1),
    [lemmaid] NVARCHAR(8),
    [lxclass] NVARCHAR(1),
    [class] NVARCHAR(1),
    [prefix] NVARCHAR(18),
    [trunk] NVARCHAR(22),
    [back] NVARCHAR(10),
    [termin] NVARCHAR(12),
    [postcomp] NVARCHAR(8),
    [ptrunk] NVARCHAR(22),
    [ppart] NVARCHAR(1),
    [cjug] NVARCHAR(1),
    [mscjug] NVARCHAR(3),
    [msvstemiw] NVARCHAR(3),
    [pstem1] NVARCHAR(1),
    [pstem3] NVARCHAR(1),
    [cap1] NVARCHAR(1),
    [presaordif] NVARCHAR(2),
    [noaorjust] NVARCHAR(1),
    [reduplic] NVARCHAR(1),
    [stemlen] NVARCHAR(1),
    [vssuffix] NVARCHAR(1),
    [ppstemtyp] NVARCHAR(1),
    [msvstemtyp] NVARCHAR(1),
    [secaor6] NVARCHAR(1),
    [ablaut] NVARCHAR(1),
    [secperf4] NVARCHAR(1),
    [ie456nelid] NVARCHAR(1),
    [decl] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [subdecl3gp] NVARCHAR(2),
    [mlxdecl] NVARCHAR(2),
    [mslxdecl] NVARCHAR(2),
    [aug] NVARCHAR(1),
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [secaug] NVARCHAR(1),
    [augexcep] NVARCHAR(1),
    [trunkexcep] NVARCHAR(1),
    [backdomain] NVARCHAR(1),
    [btype] NVARCHAR(2),
    [btype2] NVARCHAR(4),
    [backexcep] NVARCHAR(1),
    [termexcep] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [mslemma] NVARCHAR(26),
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(4),
    [sslxclass] NVARCHAR(1),
    [mstword] NVARCHAR(26),
    [lstword] NVARCHAR(26),
    [ppmlemma] NVARCHAR(26),
    [ppmslemma] NVARCHAR(26),
    [ptcmlemma] NVARCHAR(26),
    [ptcmslemma] NVARCHAR(26),
    [lxprefix] NVARCHAR(12),
    [lxsuffix] NVARCHAR(4),
    [msmplxonly] NVARCHAR(1),
    [smplxonly] NVARCHAR(1),
    [ambiglex] NVARCHAR(1),
    [substgend] NVARCHAR(1),
    [foreign] NVARCHAR(1),
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22),
    [root2] NVARCHAR(22),
    [srootnum] INT,
    [srootnum2] INT,
    [uk1pi] INT,
    [uk1lex] INT,
    [uk1mlex] INT,
    [uk1msmpl] INT,
    [uk1ssmpl] INT,
    [uk1ppsmpl] INT,
    [uk1ppsub] INT,
    [uk1ptcsmpl] INT,
    [uk1augt] INT,
    [uk1btypdcl] INT,
    [uk1cjugt] INT,
    [uk1mscjugt] INT,
    [uk1subdt] INT,
    [subdecl3gn] NVARCHAR(3),
    [subdecl3gt] NVARCHAR(6),
    [subdeclcg] NVARCHAR(4),
    [btermindet] NVARCHAR(8),
    [mscjugpprt] NVARCHAR(4),
    [uk1ptc] INT,
    [uk1aug] INT,
    [uk1lexv] INT,
    [uk1mslxmlx] INT,
    [parsclass] NVARCHAR(1),
    [ppvstem] NVARCHAR(22),
    [iacctyp] NVARCHAR(1),
    [accclass] INT,
    [prmitv] NVARCHAR(1),
    [syncopat] BIT,
    [accrote] BIT,
    [cls] NVARCHAR(11),
    [reces] BIT,
    [sylword] NVARCHAR(30),
    [parsord] NVARCHAR(8),
    [dbtype] NVARCHAR(2),
    [mstrunk] NVARCHAR(22),
    [ptcdomain] NVARCHAR(3),
    [lstcnt] BIGINT,
    [mstcnt] BIGINT,
    [cnt] BIGINT,
    [cnto] BIGINT,
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [tv] NVARCHAR(2),
    [mood] NVARCHAR(1),
    [pers] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [mvoic] NVARCHAR(1),
    [mgend] NVARCHAR(1),
    [mcase] NVARCHAR(1),
    [pcase] NVARCHAR(1),
    [lemml] NVARCHAR(1),
    [mlemml] NVARCHAR(1),
    [pplemml] NVARCHAR(1),
    [ptclemml] NVARCHAR(1),
    [sslemml] NVARCHAR(1),
    [mslemml] NVARCHAR(1),
    [ppslemml] NVARCHAR(1),
    [ptcslemml] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prefix')
BEGIN

CREATE TABLE [prefix] (
    [prefix] NVARCHAR(18),
    [slxprefix] NVARCHAR(12)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'postcomp')
BEGIN

CREATE TABLE [postcomp] (
    [postcomp] NVARCHAR(8),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subsyst')
BEGIN

CREATE TABLE [subsyst] (
    [subsyst] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcmlexeme')
BEGIN

CREATE TABLE [ptcmlexeme] (
    [ptcmlemma] NVARCHAR(26),
    [ptcmslemma] NVARCHAR(26),
    [class] NVARCHAR(1),
    [prefix] NVARCHAR(18),
    [ppart] NVARCHAR(1),
    [ppmlemma] NVARCHAR(26),
    [mlemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [ptcdomain] NVARCHAR(3),
    [uk1mlex] INT,
    [uk1ppsub] INT,
    [uk1ptcsmpl] INT,
    [uk1pi] INT,
    [uk1ptc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accclass')
BEGIN

CREATE TABLE [accclass] (
    [acccsect] INT,
    [acccat] INT,
    [accrul] INT,
    [accclass] INT,
    [descr] NVARCHAR(80),
    [recesdflt] NVARCHAR(1),
    [accclassql] NVARCHAR(MAX),
    [accsqlmin] NVARCHAR(MAX),
    [d1ord] INT,
    [cacctypr] NVARCHAR(1),
    [nobuild] BIT,
    [inflcnt] BIGINT,
    [gntcnt] BIGINT,
    [inflpct] DECIMAL(4,1),
    [gntpct] DECIMAL(4,1),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'predpos_lem_adjtyp')
BEGIN

CREATE TABLE [predpos_lem_adjtyp] (
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [adjtyp] NVARCHAR(1),
    [uk1lex] INT,
    [cnt] BIGINT,
    [uk1ppla] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxrul')
BEGIN

CREATE TABLE [syntxrul] (
    [rulnum] INT,
    [obs] INT,
    [desc] NVARCHAR(40),
    [topic] NVARCHAR(40),
    [engrule] NVARCHAR(MAX),
    [techrule] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rules')
BEGIN

CREATE TABLE [rules] (
    [rulenum] INT,
    [descr] NVARCHAR(80),
    [mainattr] NVARCHAR(30),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tens')
BEGIN

CREATE TABLE [tens] (
    [tens] NVARCHAR(1),
    [indicdescr] NVARCHAR(20),
    [indicdesc2] NVARCHAR(80),
    [finnonind] NVARCHAR(12),
    [infinite] NVARCHAR(12),
    [aspect] NVARCHAR(1),
    [primhist] NVARCHAR(10),
    [tensmoods] NVARCHAR(6),
    [aug] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modrulmod')
BEGIN

CREATE TABLE [modrulmod] (
    [modrulmod] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [modprg] NVARCHAR(20)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'isubpos')
BEGIN

CREATE TABLE [isubpos] (
    [isubpos] NVARCHAR(1),
    [npos] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexlicenrep')
BEGIN

CREATE TABLE [lexlicenrep] (
    [replicen] NVARCHAR(6),
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [report] NVARCHAR(5),
    [licord] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'interface')
BEGIN

CREATE TABLE [interface] (
    [interface] NVARCHAR(80),
    [idate] DATE,
    [comment] NVARCHAR(MAX),
    [prk1iface] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accclasdet')
BEGIN

CREATE TABLE [accclasdet] (
    [accclass] INT,
    [dcolnam1] NVARCHAR(10),
    [prk1acdet] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxdtrmtyp')
BEGIN

CREATE TABLE [lxdtrmtyp] (
    [lxdtrmtyp] INT,
    [descr] NVARCHAR(80),
    [hddep] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ccfcc')
BEGIN

CREATE TABLE [ccfcc] (
    [ccf] INT,
    [cc] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltype2')
BEGIN

CREATE TABLE [coltype2] (
    [coltype2] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [coltyp] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramsourc_critiq')
BEGIN

CREATE TABLE [gramsourc_critiq] (
    [source] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [issue] NVARCHAR(100),
    [page] INT,
    [prk1issu] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'relintim')
BEGIN

CREATE TABLE [relintim] (
    [relintoutl] NVARCHAR(10),
    [relintrang] NVARCHAR(35),
    [relintnam] NVARCHAR(40),
    [ranatomy] NVARCHAR(1),
    [relintord] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g')
BEGIN

CREATE TABLE [subdecl3g] (
    [subdecl3g] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [gends] NVARCHAR(3),
    [subdecls] NVARCHAR(9),
    [classes] NVARCHAR(8),
    [decllist] NVARCHAR(40),
    [twotermin] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subsystfcolnam')
BEGIN

CREATE TABLE [subsystfcolnam] (
    [subsyst] NVARCHAR(1),
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [prk1sbfc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dnfuncr')
BEGIN

CREATE TABLE [dnfuncr] (
    [dnfuncr] NVARCHAR(1),
    [dnfuncnam] NVARCHAR(14),
    [functyp] NVARCHAR(1),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ancpivot')
BEGIN

CREATE TABLE [ancpivot] (
    [filnam] NVARCHAR(20),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'somegrp')
BEGIN

CREATE TABLE [somegrp] (
    [subsartmen] NVARCHAR(1),
    [mengrp] INT,
    [somegrp] INT,
    [gntnum] INT,
    [subsartm] NVARCHAR(1),
    [aox] NVARCHAR(1),
    [mdx] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl_termin')
BEGIN

CREATE TABLE [mlxdecl_termin] (
    [mlxdecl] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [case] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [subdecl] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [mlxdeclgnd] NVARCHAR(3),
    [mlxdeclt] NVARCHAR(5),
    [uk1subdt] INT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rcclassif2')
BEGIN

CREATE TABLE [rcclassif2] (
    [bk] INT,
    [verse] NVARCHAR(7),
    [transform] NVARCHAR(MAX),
    [c1] NVARCHAR(1),
    [prep] NVARCHAR(1),
    [c3] NVARCHAR(1),
    [incorp] NVARCHAR(1),
    [attrac] NVARCHAR(1),
    [c6] NVARCHAR(1),
    [c7] NVARCHAR(15),
    [c8] NVARCHAR(1),
    [clemprofil] NVARCHAR(23),
    [cupfunc] NVARCHAR(1),
    [crchan] NVARCHAR(1),
    [creport] NVARCHAR(5),
    [creport2] NVARCHAR(5),
    [crecnum] INT,
    [crptr] INT,
    [refcmpl] INT,
    [crecnum2] INT,
    [pupfunc] NVARCHAR(1),
    [prchan] NVARCHAR(1),
    [preport] NVARCHAR(5),
    [word] NVARCHAR(20),
    [precnum] INT,
    [srcptr] INT,
    [osrcptr] INT,
    [srcclass] NVARCHAR(1),
    [pcase] NVARCHAR(1),
    [chlemprofi] NVARCHAR(23),
    [chupfunc] NVARCHAR(1),
    [chrchan] NVARCHAR(1),
    [chreport] NVARCHAR(5),
    [chrecnum] INT,
    [chcase] NVARCHAR(1),
    [phlemprofi] NVARCHAR(23),
    [phupfunc] NVARCHAR(1),
    [phrchan] NVARCHAR(1),
    [phreport] NVARCHAR(5),
    [class] NVARCHAR(1),
    [ecase] NVARCHAR(1),
    [eupfunc] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qmarkimarker')
BEGIN

CREATE TABLE [qmarkimarker] (
    [mgntnum] INT,
    [qstructyp] NVARCHAR(1),
    [qderivmeth] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'alias')
BEGIN

CREATE TABLE [alias] (
    [vvpalias] NVARCHAR(10),
    [colnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'curmode')
BEGIN

CREATE TABLE [curmode] (
    [curmode] INT,
    [descr] NVARCHAR(80),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'constpgntnum')
BEGIN

CREATE TABLE [constpgntnum] (
    [const] INT,
    [constgrp] INT,
    [constp] INT,
    [gntnum] INT,
    [prk1const] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexeme')
BEGIN

CREATE TABLE [lexeme] (
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [uk1lex] INT,
    [lxclass] NVARCHAR(1),
    [gend2n] NVARCHAR(1),
    [pronadj] NVARCHAR(1),
    [predpos] NVARCHAR(1),
    [postpos] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [lr] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [ppt] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [cmpr] NVARCHAR(1),
    [lsyntmorph] NVARCHAR(1),
    [prontyp] NVARCHAR(1),
    [lextyp] NVARCHAR(1),
    [conjtyp] NVARCHAR(1),
    [refadvsw] NVARCHAR(1),
    [interrogat] NVARCHAR(1),
    [ssupplet] NVARCHAR(1),
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(4),
    [lxprefix] NVARCHAR(12),
    [sprep] NVARCHAR(4),
    [sprep1] NVARCHAR(4),
    [apriv] BIT,
    [lxsuffix] NVARCHAR(4),
    [jsubst] NVARCHAR(1),
    [substgend] NVARCHAR(1),
    [foreign] NVARCHAR(1),
    [lxmarkrtyp] NVARCHAR(1),
    [lclitictyp] NVARCHAR(1),
    [cc] INT,
    [grcolate] NVARCHAR(20),
    [wstyp] NVARCHAR(1),
    [mprepoptyp] NVARCHAR(1),
    [lreqrep2] NVARCHAR(1),
    [genobj] NVARCHAR(1),
    [datobj] NVARCHAR(1),
    [determ] NVARCHAR(1),
    [tmp] NVARCHAR(1),
    [loctmp] NVARCHAR(1),
    [condit] BIT,
    [bmain] BIT,
    [lexord] INT,
    [cnt] BIGINT,
    [numval] INT,
    [attrscale] INT,
    [parsclass] NVARCHAR(1),
    [uk1ssmpl] INT,
    [uk1pi] INT,
    [vnoun] NVARCHAR(1),
    [priorpc] NVARCHAR(1),
    [terminalex] BIT,
    [strongadv] NVARCHAR(1),
    [uncompound] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bkchapvers')
BEGIN

CREATE TABLE [bkchapvers] (
    [bkchap] NVARCHAR(4),
    [bkchapvers] NVARCHAR(7),
    [roword7] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl_ptcdomain')
BEGIN

CREATE TABLE [mlxdecl_ptcdomain] (
    [mlxdecl] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [ptcdomain] NVARCHAR(3),
    [mlxdeclptc] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'leedy')
BEGIN

CREATE TABLE [leedy] (
    [bkchapvers] NVARCHAR(7),
    [agree] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [passage] NVARCHAR(50),
    [leedy_issu] NVARCHAR(50),
    [prk1leed] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pnsjust')
BEGIN

CREATE TABLE [pnsjust] (
    [pnsjust] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [pnssubj] NVARCHAR(1),
    [artsubj] NVARCHAR(1),
    [artpns] NVARCHAR(1),
    [pnspron] NVARCHAR(1),
    [subjpron] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp2')
BEGIN

CREATE TABLE [adjtyp2] (
    [adjtyp2] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acfpair] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntstru')
BEGIN

CREATE TABLE [gntstru] (
    [colnam] NVARCHAR(10),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [colord] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gendexcep')
BEGIN

CREATE TABLE [gendexcep] (
    [gendexcep1] NVARCHAR(1),
    [gendexcep] NVARCHAR(1),
    [headtyp] NVARCHAR(1),
    [grel] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp2_predpos2')
BEGIN

CREATE TABLE [adjtyp2_predpos2] (
    [adjtyp2] NVARCHAR(1),
    [predpos2] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prepelide')
BEGIN

CREATE TABLE [prepelide] (
    [prep] NVARCHAR(4),
    [prepv] NVARCHAR(4),
    [preph] NVARCHAR(4),
    [prepk] NVARCHAR(4),
    [prept] NVARCHAR(4),
    [prepp] NVARCHAR(4),
    [prepl] NVARCHAR(4),
    [preps] NVARCHAR(4)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemgov_opcase')
BEGIN

CREATE TABLE [lemgov_opcase] (
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [caseder] NVARCHAR(1),
    [manyone] NVARCHAR(1),
    [uk1lex] INT,
    [uk1lgovop] INT,
    [cnt] BIGINT,
    [distinctio] NVARCHAR(20)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wellknownwords')
BEGIN

CREATE TABLE [wellknownwords] (
    [lemma] NVARCHAR(26),
    [gntnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkey')
BEGIN

CREATE TABLE [fkey] (
    [pfilnam] NVARCHAR(20),
    [uknum] INT,
    [pcolnam] NVARCHAR(10),
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [fkeycol] NVARCHAR(10),
    [compord] INT,
    [fkwhere] NVARCHAR(140),
    [sqlnum] INT,
    [comment] NVARCHAR(MAX),
    [paring] NVARCHAR(1),
    [fkeycomplx] NVARCHAR(MAX),
    [subwhere] NVARCHAR(75),
    [emptwhere] NVARCHAR(100),
    [uk1cfilfk] INT,
    [uk1ukcoln] INT,
    [uk1uk] INT,
    [prk1fkey] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mengrp')
BEGIN

CREATE TABLE [mengrp] (
    [mengrp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prg')
BEGIN

CREATE TABLE [prg] (
    [prg] NVARCHAR(20),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prgtyp] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'semfuncc')
BEGIN

CREATE TABLE [semfuncc] (
    [semfunc] NVARCHAR(5),
    [class] NVARCHAR(1),
    [lxcat] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prgtxt')
BEGIN

CREATE TABLE [prgtxt] (
    [filnam] NVARCHAR(25),
    [systm] NVARCHAR(20),
    [fil] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'presaordif')
BEGIN

CREATE TABLE [presaordif] (
    [presaordif] NVARCHAR(2),
    [pstem1] NVARCHAR(1),
    [pstem3] NVARCHAR(1),
    [msvtyp] NVARCHAR(3),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT,
    [msvstemiw] NVARCHAR(3)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'linktyp5s')
BEGIN

CREATE TABLE [linktyp5s] (
    [linktyp5s] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organizhier')
BEGIN

CREATE TABLE [organizhier] (
    [topicnum] INT,
    [dtopicnum] INT,
    [topord] NVARCHAR(1),
    [prk1orgnzh] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parshdwd')
BEGIN

CREATE TABLE [parshdwd] (
    [parshdwd] NVARCHAR(23),
    [lemprofil] NVARCHAR(23),
    [lexart] NVARCHAR(2)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corresp2')
BEGIN

CREATE TABLE [corresp2] (
    [recnum] INT,
    [kaigrp] INT,
    [kaityp] NVARCHAR(1),
    [kaisub] NVARCHAR(1),
    [subrecnum] INT,
    [shardinf] INT,
    [subtyp] NVARCHAR(1),
    [complsen] INT,
    [subcmplsen] INT,
    [prox] INT,
    [report] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scraltkeys')
BEGIN

CREATE TABLE [scraltkeys] (
    [comment] NVARCHAR(MAX),
    [scrnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modrulmenu')
BEGIN

CREATE TABLE [modrulmenu] (
    [modrulmod] INT,
    [modrulmenu] INT,
    [descr] NVARCHAR(80),
    [procnam] NVARCHAR(20),
    [basfilnam] NVARCHAR(20),
    [modrulmprg] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inflmorph2')
BEGIN

CREATE TABLE [inflmorph2] (
    [mword] NVARCHAR(26),
    [mwordu] NVARCHAR(42),
    [breather] NVARCHAR(1),
    [breathpos] INT,
    [accent] NVARCHAR(1),
    [acc1pos] INT,
    [upper] NVARCHAR(1),
    [diervowl] NVARCHAR(1),
    [dierpos] INT,
    [iotasvowl1] NVARCHAR(1),
    [iotaspos1] INT,
    [iotasvowl2] NVARCHAR(1),
    [iotaspos2] INT,
    [acc2pos] INT,
    [crasis] INT,
    [elision] INT,
    [cacctyp] NVARCHAR(1),
    [origspel] NVARCHAR(20),
    [wlen] INT,
    [sylcnt] INT,
    [stcntx] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fknot')
BEGIN

CREATE TABLE [fknot] (
    [pfilnam] NVARCHAR(30),
    [uknum] INT,
    [cfilnam] NVARCHAR(30),
    [fail] INT,
    [fksql] NVARCHAR(MAX),
    [fksqlrev] NVARCHAR(MAX),
    [keepexempt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul1')
BEGIN

CREATE TABLE [accrul1] (
    [accrul0] INT,
    [accrul1] INT,
    [descr] NVARCHAR(80),
    [inflcnt] BIGINT,
    [inflpct] INT,
    [gntcnt] BIGINT,
    [gntpct] INT,
    [majrul] BIT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clclass8')
BEGIN

CREATE TABLE [clclass8] (
    [clclass8] NVARCHAR(1),
    [clclas8nam] NVARCHAR(20),
    [lexclass] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl_termin')
BEGIN

CREATE TABLE [subdecl_termin] (
    [decl] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [numb] NVARCHAR(1),
    [case] NVARCHAR(1),
    [termexcep] NVARCHAR(1),
    [termin] NVARCHAR(12),
    [cnt] BIGINT,
    [uk1subdt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'policy')
BEGIN

CREATE TABLE [policy] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1pol] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'greport2')
BEGIN

CREATE TABLE [greport2] (
    [greport1] NVARCHAR(2),
    [greport2] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt_report] BIGINT,
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hcusc')
BEGIN

CREATE TABLE [hcusc] (
    [hcusc] NVARCHAR(3),
    [lxcat] NVARCHAR(1),
    [hcfuncset] NVARCHAR(2),
    [usctyp] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [descr] NVARCHAR(80),
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qmark')
BEGIN

CREATE TABLE [qmark] (
    [qmark] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfcolgramtag')
BEGIN

CREATE TABLE [tocfcolgramtag] (
    [colnam] NVARCHAR(10),
    [val1] NVARCHAR(5),
    [gramtag] INT,
    [prk1tocgt] INT,
    [gramtag1] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlexeme')
BEGIN

CREATE TABLE [mlexeme] (
    [mslemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [mlemma] NVARCHAR(26),
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [mlxdecl] NVARCHAR(2),
    [msmplxonly] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1mlex] INT,
    [uk1lex] INT,
    [uk1msmpl] INT,
    [uk1pi] INT,
    [uk1btypdcl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cfilfkeynum')
BEGIN

CREATE TABLE [cfilfkeynum] (
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [pfilnam] NVARCHAR(20),
    [uknum] INT,
    [uk1uk] INT,
    [uk1cfilfk] INT,
    [paring] NVARCHAR(1),
    [errcnt] INT,
    [werrcnt] INT,
    [fkeysql] NVARCHAR(MAX),
    [weedsql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hlemrepsem')
BEGIN

CREATE TABLE [hlemrepsem] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [cnt] BIGINT,
    [uk1repsem] INT,
    [uk1hlrs] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'oopath')
BEGIN

CREATE TABLE [oopath] (
    [oopathnum] INT,
    [oopath] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rdt')
BEGIN

CREATE TABLE [rdt] (
    [report] NVARCHAR(5),
    [rdtid] INT,
    [prk1rdt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tvppart')
BEGIN

CREATE TABLE [tvppart] (
    [tv] NVARCHAR(2),
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [ppart] NVARCHAR(1),
    [iparadigm] NVARCHAR(26),
    [ptcdomain] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [aug] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mscjug_termin')
BEGIN

CREATE TABLE [mscjug_termin] (
    [mscjug] NVARCHAR(3),
    [pars7] NVARCHAR(7),
    [cjug] NVARCHAR(1),
    [back] NVARCHAR(10),
    [termin] NVARCHAR(12),
    [termexcep] NVARCHAR(1),
    [parsord] NVARCHAR(8),
    [subdecl3g] NVARCHAR(2),
    [subdecl] NVARCHAR(2),
    [mscjugpprt] NVARCHAR(4),
    [cnt] BIGINT,
    [pct] INT,
    [uk1mscjugt] INT,
    [uk1cjugt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualfkey')
BEGIN

CREATE TABLE [dualfkey] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [ukwhere] NVARCHAR(100),
    [fkey1col] INT,
    [uk1dualuk] INT,
    [uk1dualfk] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'openoffice_files')
BEGIN

CREATE TABLE [openoffice_files] (
    [oofilnum] INT,
    [oofilnam] NVARCHAR(80),
    [oopathnum] INT,
    [import] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eic')
BEGIN

CREATE TABLE [eic] (
    [report_a] NVARCHAR(5),
    [claustyp] NVARCHAR(5),
    [report_b] NVARCHAR(5),
    [art] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rephfuncderiv3')
BEGIN

CREATE TABLE [rephfuncderiv3] (
    [hclass] NVARCHAR(1),
    [class] NVARCHAR(1),
    [hdfunc] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [rephfunc2] NVARCHAR(1),
    [cnt2] BIGINT,
    [uk1deriv3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocoutlin')
BEGIN

CREATE TABLE [tocoutlin] (
    [outdescr] NVARCHAR(148),
    [cnt] BIGINT,
    [indent] INT,
    [order1] INT,
    [gramtag] INT,
    [order2] INT,
    [order3] NVARCHAR(5),
    [val1] NVARCHAR(5),
    [tocdescr] NVARCHAR(80),
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [order2h] INT,
    [order2d1] INT,
    [order2n] INT,
    [order2p] INT,
    [order2eb] INT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uk1')
BEGIN

CREATE TABLE [uk1] (
    [filnam] NVARCHAR(30),
    [uknum] INT,
    [colnam] NVARCHAR(30),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [uktyp] NVARCHAR(1),
    [ukcols] NVARCHAR(70),
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'senp')
BEGIN

CREATE TABLE [senp] (
    [bk] INT,
    [period] INT,
    [senp] INT,
    [bkvers] NVARCHAR(13),
    [sen] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sglfkey')
BEGIN

CREATE TABLE [sglfkey] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [sglfksql] NVARCHAR(MAX),
    [fkey1col] INT,
    [prk1sglfk] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'decl')
BEGIN

CREATE TABLE [decl] (
    [decl] NVARCHAR(1),
    [ddescr] NVARCHAR(100),
    [cnt] BIGINT,
    [cnt_mlemma] INT,
    [roword] INT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corresp3')
BEGIN

CREATE TABLE [corresp3] (
    [recnum] INT,
    [subrecnum] INT,
    [prim] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocpair')
BEGIN

CREATE TABLE [tocpair] (
    [order2a] INT,
    [order2] INT,
    [indenta] INT,
    [indentb] INT,
    [prk1tocpr] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'r2report')
BEGIN

CREATE TABLE [r2report] (
    [report] NVARCHAR(5),
    [r2dfunc] NVARCHAR(6),
    [r2sclass] NVARCHAR(12)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accsect')
BEGIN

CREATE TABLE [accsect] (
    [accsect] INT,
    [descr] NVARCHAR(80),
    [cacctypc] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'attrlabel')
BEGIN

CREATE TABLE [attrlabel] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [lcolnam] NVARCHAR(10),
    [labeltyp] NVARCHAR(1),
    [sql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [prk1alabel] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'represol')
BEGIN

CREATE TABLE [represol] (
    [represol] INT,
    [descr] NVARCHAR(80),
    [rcase] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'xpcfpair')
BEGIN

CREATE TABLE [xpcfpair] (
    [pfilnam] NVARCHAR(20),
    [cfilnam] NVARCHAR(20),
    [uknum] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppsmpl')
BEGIN

CREATE TABLE [ppsmpl] (
    [mslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [ptrunk] NVARCHAR(22),
    [cjug] NVARCHAR(1),
    [ppmslemma] NVARCHAR(26),
    [ppvstem] NVARCHAR(22),
    [ppstemtyp] NVARCHAR(1),
    [ablaut] NVARCHAR(1),
    [reduplic] NVARCHAR(1),
    [root] NVARCHAR(22),
    [stemlen] NVARCHAR(1),
    [ie456nelid] NVARCHAR(1),
    [uk1ppsmpl] INT,
    [uk1msmpl] INT,
    [uk1pi] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'strucgap')
BEGIN

CREATE TABLE [strucgap] (
    [srecnum] INT,
    [orecnum2] INT,
    [segtyp] NVARCHAR(1),
    [segnum] INT,
    [subshead] INT,
    [segjust] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkeyerr')
BEGIN

CREATE TABLE [fkeyerr] (
    [fktempid] INT,
    [cfilnam] NVARCHAR(20),
    [fkeynum] INT,
    [paring] INT,
    [cnt] BIGINT,
    [fksql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'oto_oc')
BEGIN

CREATE TABLE [oto_oc] (
    [bkchapvers] NVARCHAR(7),
    [otofunc] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [report] NVARCHAR(5),
    [prk1oto] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'back_subdecl3g')
BEGIN

CREATE TABLE [back_subdecl3g] (
    [subdecl3g] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [class] NVARCHAR(1),
    [cnt] BIGINT,
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [backexcep] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'newoldkaib')
BEGIN

CREATE TABLE [newoldkaib] (
    [report] NVARCHAR(5),
    [cnt] BIGINT,
    [restrptr] NVARCHAR(1),
    [refadv] BIGINT,
    [foreward] BIGINT,
    [kaigrp] BIGINT,
    [min_cnstnu] INT,
    [max_cnstnu] INT,
    [min_recnum] INT,
    [max_recnum] INT,
    [cmplsen] INT,
    [strcrn] INT,
    [shared] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'term')
BEGIN

CREATE TABLE [term] (
    [tid] INT,
    [intid] NVARCHAR(1),
    [term] NVARCHAR(60),
    [import] INT,
    [comment] NVARCHAR(MAX),
    [termtyp] NVARCHAR(1),
    [cc] INT,
    [tdate] DATE,
    [synonym] NVARCHAR(60),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocdim')
BEGIN

CREATE TABLE [tocdim] (
    [tocdim] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemprofil2')
BEGIN

CREATE TABLE [lemprofil2] (
    [lemma] NVARCHAR(26),
    [lemma2] NVARCHAR(26),
    [equalt] NVARCHAR(1),
    [lxclass] NVARCHAR(1),
    [lxclass2] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pcfpair')
BEGIN

CREATE TABLE [pcfpair] (
    [filnam1] NVARCHAR(20),
    [pfilnam1] NVARCHAR(20),
    [uk1pcf] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rephfunc')
BEGIN

CREATE TABLE [rephfunc] (
    [rephfunc] NVARCHAR(1),
    [rephfuncnm] NVARCHAR(14),
    [osc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'studies2')
BEGIN

CREATE TABLE [studies2] (
    [study2] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [sql] NVARCHAR(MAX),
    [prk1stud2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'frclaustyp')
BEGIN

CREATE TABLE [frclaustyp] (
    [frclaustyp] NVARCHAR(4),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nmstwords')
BEGIN

CREATE TABLE [nmstwords] (
    [nmstword] NVARCHAR(26),
    [mstword] NVARCHAR(26),
    [nstreas] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1nmstw] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gvd')
BEGIN

CREATE TABLE [gvd] (
    [gvd] INT,
    [grel] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [disclem] BIT,
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'termoutlin')
BEGIN

CREATE TABLE [termoutlin] (
    [term_defin] NVARCHAR(80),
    [tid] INT,
    [tid2] INT,
    [ordfactor] NVARCHAR(9),
    [synonym] NVARCHAR(60),
    [comment] NVARCHAR(MAX),
    [prk1termol] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkm')
BEGIN

CREATE TABLE [fkm] (
    [cfilnam] NVARCHAR(30),
    [pfilnam] NVARCHAR(30),
    [uknum] INT,
    [fkmsql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [errcnt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rowordin')
BEGIN

CREATE TABLE [rowordin] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bsrelder')
BEGIN

CREATE TABLE [bsrelder] (
    [srel] NVARCHAR(5),
    [bsrelder] NVARCHAR(5),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkey1typ')
BEGIN

CREATE TABLE [fkey1typ] (
    [fkey1typ] NVARCHAR(1),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stlxcjug_termin')
BEGIN

CREATE TABLE [stlxcjug_termin] (
    [lxcjug] NVARCHAR(3),
    [pars7] NVARCHAR(7),
    [cjug] NVARCHAR(1),
    [back] NVARCHAR(10),
    [termin] NVARCHAR(12),
    [termexcep] NVARCHAR(1),
    [secjug] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msmpl')
BEGIN

CREATE TABLE [msmpl] (
    [mslemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [mslxdecl] NVARCHAR(2),
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(4),
    [mscjug] NVARCHAR(3),
    [msvstemiw] NVARCHAR(3),
    [dbtype] NVARCHAR(2),
    [mstrunk] NVARCHAR(22),
    [lxclass] NVARCHAR(1),
    [presaordif] NVARCHAR(2),
    [msvstemtyp] NVARCHAR(1),
    [secaor6] NVARCHAR(1),
    [secperf4] NVARCHAR(1),
    [noaorjust] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1msmpl] INT,
    [uk1ssmpl] INT,
    [uk1pi] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'casexcep')
BEGIN

CREATE TABLE [casexcep] (
    [casexctyp] NVARCHAR(1),
    [casexcep] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'phrasename')
BEGIN

CREATE TABLE [phrasename] (
    [phrasename] NVARCHAR(28),
    [phrasecode] NVARCHAR(7),
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kairep')
BEGIN

CREATE TABLE [kairep] (
    [kairep] NVARCHAR(5),
    [cnt] BIGINT,
    [reportcnt] BIGINT,
    [acfpair] NVARCHAR(2),
    [acfpair2] NVARCHAR(2),
    [roword3] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srootnum')
BEGIN

CREATE TABLE [srootnum] (
    [root1] NVARCHAR(22),
    [root] NVARCHAR(22),
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(4),
    [srootnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dbfcolignor')
BEGIN

CREATE TABLE [dbfcolignor] (
    [filname] NVARCHAR(30),
    [typ] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colnam')
BEGIN

CREATE TABLE [colnam] (
    [colnam] NVARCHAR(10),
    [shortcnam] NVARCHAR(28),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [longname] NVARCHAR(80),
    [vvtype] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [coltyp2] NVARCHAR(1),
    [dens] BIT,
    [fcnum] INT,
    [fchdcol] BIT,
    [vvrlabltyp] NVARCHAR(1),
    [import] INT,
    [obsolesc] BIT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [delstat] NVARCHAR(1),
    [cc] INT,
    [vvsourcfil] NVARCHAR(20),
    [vvpalias] NVARCHAR(10),
    [vvpafilnam] NVARCHAR(20),
    [vvccfilnam] NVARCHAR(20),
    [vvqalias] NVARCHAR(10),
    [pdesfilnam] NVARCHAR(20),
    [pdeslev] INT,
    [pdestyp] NVARCHAR(1),
    [rlablfil] NVARCHAR(20),
    [rlablcol] NVARCHAR(10),
    [rlablsql] NVARCHAR(MAX),
    [uknum] INT,
    [mx] INT,
    [gntscope] NVARCHAR(1),
    [selfjoin] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'intimlev')
BEGIN

CREATE TABLE [intimlev] (
    [intimlev] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [ac] NVARCHAR(1),
    [corelev] NVARCHAR(5),
    [funcsystem] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpolhier')
BEGIN

CREATE TABLE [codpolhier] (
    [codpolnum] INT,
    [codpolnum2] INT,
    [codpolord] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dproto_supplet')
BEGIN

CREATE TABLE [dproto_supplet] (
    [dproto] NVARCHAR(20),
    [lexart] NVARCHAR(2)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'abbrev')
BEGIN

CREATE TABLE [abbrev] (
    [abbrev] NVARCHAR(6),
    [abbrdescr] NVARCHAR(80),
    [termtyp] NVARCHAR(1),
    [import] INT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acclink')
BEGIN

CREATE TABLE [acclink] (
    [gntnum] INT,
    [acchain] INT,
    [iacctypduo] NVARCHAR(2),
    [acclinktyp] NVARCHAR(1),
    [acclinktp5] NVARCHAR(1),
    [enclinktyp] INT,
    [accrul2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype_coltyp2_xref')
BEGIN

CREATE TABLE [vvtype_coltyp2_xref] (
    [vvtype] NVARCHAR(1),
    [coltyp2] NVARCHAR(1),
    [coltyp] NVARCHAR(1),
    [cnt] BIGINT,
    [min_colnam] NVARCHAR(10),
    [max_colnam] NVARCHAR(10),
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'projprgs')
BEGIN

CREATE TABLE [projprgs] (
    [projnum] INT,
    [prgnum] INT,
    [progname] NVARCHAR(80),
    [prgdate] DATE,
    [comment] NVARCHAR(MAX),
    [projprg] NVARCHAR(MAX),
    [prk1proj] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqlnumex')
BEGIN

CREATE TABLE [sqlnumex] (
    [sqlnumex] INT,
    [sqlnum] INT,
    [justreas] INT,
    [sqlexsql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [excnt] INT,
    [determined] BIT,
    [descr] NVARCHAR(80),
    [colnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ciupfunc')
BEGIN

CREATE TABLE [ciupfunc] (
    [ciupfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'repsemfunc')
BEGIN

CREATE TABLE [repsemfunc] (
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [cnt] BIGINT,
    [advtype] NVARCHAR(3),
    [uk1repsem] INT,
    [comment] NVARCHAR(MAX),
    [intimlev] NVARCHAR(1),
    [ca] NVARCHAR(1),
    [srel] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cconstp')
BEGIN

CREATE TABLE [cconstp] (
    [const] INT,
    [constp] INT,
    [optreq] NVARCHAR(1),
    [partdescr] NVARCHAR(80),
    [cconstp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkey1col')
BEGIN

CREATE TABLE [fkey1col] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [fcolnum] INT,
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [fktyp] NVARCHAR(1),
    [uk1ukcoln] INT,
    [fork] INT,
    [fkey1col] INT,
    [uk1fkr] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemrepsemopcasevt')
BEGIN

CREATE TABLE [lemrepsemopcasevt] (
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [case] NVARCHAR(1),
    [verbtype] NVARCHAR(1),
    [uk1lrscv] INT,
    [cnt] BIGINT,
    [pct] INT,
    [min_gntnum] INT,
    [max_gntnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organizn')
BEGIN

CREATE TABLE [organizn] (
    [topicnum] INT,
    [colnam] NVARCHAR(10),
    [overnum] INT,
    [sqlnum] INT,
    [viewid] INT,
    [prk1orgnzn] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'larg_altjust')
BEGIN

CREATE TABLE [larg_altjust] (
    [mslemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [altjust] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [prk1laltj] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'repdates')
BEGIN

CREATE TABLE [repdates] (
    [gntnum] INT,
    [report] NVARCHAR(5),
    [repdat] DATE,
    [repchdat] DATE,
    [roword7] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmaid')
BEGIN

CREATE TABLE [lemmaid] (
    [lemmaid] NVARCHAR(8),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asmtyp')
BEGIN

CREATE TABLE [asmtyp] (
    [asmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstvers')
BEGIN

CREATE TABLE [cnstvers] (
    [cnstrow] INT,
    [bkvers] NVARCHAR(13),
    [senp] INT,
    [setnum] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nondefault_ihus')
BEGIN

CREATE TABLE [nondefault_ihus] (
    [ihfunc] NVARCHAR(1),
    [hlxcat] NVARCHAR(1),
    [acfpair] NVARCHAR(2),
    [grel] NVARCHAR(5),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu2')
BEGIN

CREATE TABLE [gamenu2] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(100),
    [sqlnum] INT,
    [cnt] BIGINT,
    [excep] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvatyppair')
BEGIN

CREATE TABLE [vvatyppair] (
    [vvatyppair] NVARCHAR(6),
    [vvfcoltypa] NVARCHAR(3),
    [vvfcoltype] NVARCHAR(3),
    [acoltype] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqltyp2')
BEGIN

CREATE TABLE [sqltyp2] (
    [sqltyp2] INT,
    [descr] NVARCHAR(80),
    [sqltyp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rrepderx')
BEGIN

CREATE TABLE [rrepderx] (
    [report] NVARCHAR(5),
    [colnam] NVARCHAR(10),
    [prk1repdx] INT,
    [sdreport] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'otherels')
BEGIN

CREATE TABLE [otherels] (
    [gntnum] INT,
    [report] NVARCHAR(5),
    [subgntnum] INT,
    [othereltyp] NVARCHAR(1),
    [prk1transv] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportcc')
BEGIN

CREATE TABLE [reportcc] (
    [report] NVARCHAR(5),
    [class] NVARCHAR(1),
    [hclass] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1repcc] INT,
    [uscpair] NVARCHAR(4),
    [conver] NVARCHAR(1),
    [fragment] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mjstructyp')
BEGIN

CREATE TABLE [mjstructyp] (
    [mjstructyp] NVARCHAR(2),
    [acdfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [import] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul')
BEGIN

CREATE TABLE [accrul] (
    [acccsect] INT,
    [acccat] INT,
    [accrul] INT,
    [descr] NVARCHAR(80),
    [cacctypr] NVARCHAR(1),
    [isosyl] NVARCHAR(1),
    [recesdflt] NVARCHAR(1),
    [prmitv2] NVARCHAR(1),
    [nobuild] BIT,
    [inflcnt] BIGINT,
    [gntcnt] BIGINT,
    [inflpct] DECIMAL(4,1),
    [gntpct] DECIMAL(4,1),
    [accnord] INT,
    [accrulsql] NVARCHAR(MAX),
    [accrulsql2] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ncodes')
BEGIN

CREATE TABLE [ncodes] (
    [colnam] NVARCHAR(10),
    [ncode] INT,
    [descr100] NVARCHAR(100),
    [cntincol] BIGINT,
    [pctincol] INT,
    [prk1ncodes] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refrel2')
BEGIN

CREATE TABLE [refrel2] (
    [refrel] NVARCHAR(5),
    [descr] NVARCHAR(120),
    [stage] INT,
    [stage1] NVARCHAR(16),
    [sep] NVARCHAR(1),
    [anaclass] NVARCHAR(1),
    [srcclass] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [pctingcver] DECIMAL(4,1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrow_cnstgrp')
BEGIN

CREATE TABLE [cnstrow_cnstgrp] (
    [cnstrow] INT,
    [bkchapvers] NVARCHAR(7),
    [cnstgrp] INT,
    [primcnst] BIT,
    [senp] INT,
    [is] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rdiscours')
BEGIN

CREATE TABLE [rdiscours] (
    [express] INT,
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [report] NVARCHAR(5),
    [lxdtrmtyp] INT,
    [lxdtrmtyp2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cidnfunc')
BEGIN

CREATE TABLE [cidnfunc] (
    [cidnfunc] NVARCHAR(1),
    [dnfunc1] NVARCHAR(1),
    [dnfunc2] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstnumm')
BEGIN

CREATE TABLE [cnstnumm] (
    [cnsttyp] NVARCHAR(1),
    [cnstsect] INT,
    [cnstnumm] INT,
    [cnstmsql] NVARCHAR(MAX),
    [cnstmsqlo] NVARCHAR(MAX),
    [cnstmtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [revneg] BIT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'projects')
BEGIN

CREATE TABLE [projects] (
    [projnum] INT,
    [project] NVARCHAR(80),
    [entrydate] DATE,
    [comment] NVARCHAR(MAX),
    [projgoals] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'view')
BEGIN

CREATE TABLE [view] (
    [view] NVARCHAR(80),
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX),
    [viewid] INT,
    [fcnum] INT,
    [distribtyp] NVARCHAR(1),
    [import] INT,
    [cnt] BIGINT,
    [viewscope] NVARCHAR(1),
    [viewuk] NVARCHAR(MAX),
    [obsolesc] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fgclass')
BEGIN

CREATE TABLE [fgclass] (
    [fgclass] NVARCHAR(1),
    [fgclassnam] NVARCHAR(30),
    [lxcat] NVARCHAR(1),
    [nomclass] NVARCHAR(1),
    [m4class] NVARCHAR(1),
    [g4class] NVARCHAR(1),
    [pronominal] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'viewoutlin')
BEGIN

CREATE TABLE [viewoutlin] (
    [fcdescr] NVARCHAR(123),
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcnum] INT,
    [hfcnum] INT,
    [ordfactor] NVARCHAR(9),
    [lev] INT,
    [relord] INT,
    [viewid] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'studies')
BEGIN

CREATE TABLE [studies] (
    [study] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prog] NVARCHAR(MAX),
    [studynum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rel2')
BEGIN

CREATE TABLE [rel2] (
    [rel2] INT,
    [descrd] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [descrh] NVARCHAR(80),
    [cnstnum] INT,
    [regensql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hgrel')
BEGIN

CREATE TABLE [hgrel] (
    [hgrel] NVARCHAR(5),
    [grel] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [roword3] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fktrace')
BEGIN

CREATE TABLE [fktrace] (
    [filnam] NVARCHAR(30),
    [colnam] NVARCHAR(30),
    [tracenum] INT,
    [step] INT,
    [ofilnam] NVARCHAR(30),
    [ocolnam] NVARCHAR(30),
    [coltype2] NVARCHAR(3),
    [pfilnam] NVARCHAR(30),
    [pcolnam] NVARCHAR(30),
    [coltype3] NVARCHAR(3),
    [fkeynum] INT,
    [puknum] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'proc')
BEGIN

CREATE TABLE [proc] (
    [procname] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1proc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3gn')
BEGIN

CREATE TABLE [subdecl3gn] (
    [subdecl3g] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [subdecl3gn] NVARCHAR(3),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infl')
BEGIN

CREATE TABLE [infl] (
    [mword] NVARCHAR(26),
    [mwordu] NVARCHAR(42),
    [breather] NVARCHAR(1),
    [breathpos] INT,
    [accent] NVARCHAR(1),
    [acc1pos] INT,
    [upper] NVARCHAR(1),
    [diervowl] NVARCHAR(1),
    [dierpos] INT,
    [iotasvowl1] NVARCHAR(1),
    [iotaspos1] INT,
    [iotasvowl2] NVARCHAR(1),
    [iotaspos2] INT,
    [acc2pos] INT,
    [crasis] NVARCHAR(1),
    [elision] INT,
    [cacctyp] NVARCHAR(1),
    [wlen] INT,
    [sylcnt] INT,
    [stdm] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1diac] INT,
    [grcolate] NVARCHAR(20)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rcclassif1')
BEGIN

CREATE TABLE [rcclassif1] (
    [bk] INT,
    [verse] NVARCHAR(7),
    [transform] NVARCHAR(MAX),
    [c1] NVARCHAR(1),
    [prep] NVARCHAR(1),
    [c3] NVARCHAR(1),
    [incorp] NVARCHAR(1),
    [attrac] NVARCHAR(1),
    [c6] NVARCHAR(1),
    [c7] NVARCHAR(15),
    [c8] NVARCHAR(1),
    [clemprofil] NVARCHAR(23),
    [cupfunc] NVARCHAR(1),
    [cfrel] NVARCHAR(2),
    [creport] NVARCHAR(5),
    [creport2] NVARCHAR(5),
    [crecnum] INT,
    [crptr] INT,
    [refcmpl] INT,
    [crecnum2] INT,
    [pupfunc] NVARCHAR(1),
    [pfrel] NVARCHAR(2),
    [preport] NVARCHAR(5),
    [word] NVARCHAR(20),
    [precnum] INT,
    [srcptr] INT,
    [osrcptr] INT,
    [srcclass] NVARCHAR(1),
    [pcase] NVARCHAR(1),
    [chlemprofi] NVARCHAR(23),
    [chupfunc] NVARCHAR(1),
    [chfrel] NVARCHAR(2),
    [chreport] NVARCHAR(5),
    [chrecnum] INT,
    [chcase] NVARCHAR(1),
    [phlemprofi] NVARCHAR(23),
    [phupfunc] NVARCHAR(1),
    [phfrel] NVARCHAR(2),
    [phreport] NVARCHAR(5),
    [phclass] NVARCHAR(1),
    [eclass] NVARCHAR(1),
    [ecase] NVARCHAR(1),
    [eupfunc] NVARCHAR(1),
    [erecnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parstyp')
BEGIN

CREATE TABLE [parstyp] (
    [parstyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [m4class] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rel5')
BEGIN

CREATE TABLE [rel5] (
    [rel2] INT,
    [recnum] INT,
    [subrecnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ean')
BEGIN

CREATE TABLE [ean] (
    [mood] NVARCHAR(1),
    [claustyp] NVARCHAR(5),
    [gntnum] INT,
    [eangntnum] INT,
    [lemma] NVARCHAR(26),
    [subgntnum] INT,
    [roword] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'logosot')
BEGIN

CREATE TABLE [logosot] (
    [descrip] NVARCHAR(120),
    [comment] NVARCHAR(MAX),
    [resourse] NVARCHAR(10),
    [bkchapvers] NVARCHAR(7),
    [howbad] INT,
    [lotyp] NVARCHAR(5),
    [prk1logost] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'disctyp2')
BEGIN

CREATE TABLE [disctyp2] (
    [disctyp] NVARCHAR(1),
    [disctyp2] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpreport')
BEGIN

CREATE TABLE [cnstpreport] (
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [report] NVARCHAR(5),
    [cnt] BIGINT,
    [uk1cnstp] INT,
    [prk1cnstr] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'is')
BEGIN

CREATE TABLE [is] (
    [is] INT,
    [senp] INT,
    [bkchap] NVARCHAR(4),
    [cnt] BIGINT,
    [hgntnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxprgs')
BEGIN

CREATE TABLE [syntxprgs] (
    [prgnum] INT,
    [descr] NVARCHAR(80),
    [mustrun] INT,
    [lastrun] DATE,
    [rerundays] INT,
    [runprg] NVARCHAR(12)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'evers2')
BEGIN

CREATE TABLE [evers2] (
    [lev] INT,
    [seqn] INT,
    [rank] BIGINT,
    [icn] INT,
    [rn] INT,
    [verse] NVARCHAR(7),
    [word] NVARCHAR(20),
    [report] NVARCHAR(5),
    [phras] NVARCHAR(5),
    [gramclas] NVARCHAR(1),
    [recnum] INT,
    [bk] INT,
    [sen] INT,
    [rnw] INT,
    [period] INT,
    [hier] NVARCHAR(60),
    [section] NVARCHAR(60),
    [division] INT,
    [divno] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcorganiz')
BEGIN

CREATE TABLE [fcorganiz] (
    [fcnum] INT,
    [hfcnum] INT,
    [relord] INT,
    [topfcnum] INT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ukerr')
BEGIN

CREATE TABLE [ukerr] (
    [filnam] NVARCHAR(30),
    [uknum] INT,
    [uksql] NVARCHAR(150)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'label')
BEGIN

CREATE TABLE [label] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcolnum] INT,
    [labelsql] NVARCHAR(MAX),
    [label] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8code')
BEGIN

CREATE TABLE [utf8code] (
    [cd1] INT,
    [cd2] INT,
    [cd3] INT,
    [unicode] NVARCHAR(4),
    [preacc] NVARCHAR(3),
    [utf8] NVARCHAR(3),
    [cr1] NVARCHAR(1),
    [cr2] NVARCHAR(1),
    [cr3] NVARCHAR(1),
    [hx1] NVARCHAR(1),
    [hx2] NVARCHAR(1),
    [hx3] NVARCHAR(1),
    [hx4] NVARCHAR(1),
    [hx5] NVARCHAR(1),
    [hx6] NVARCHAR(1),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [final] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [breather] NVARCHAR(1),
    [tonic] NVARCHAR(1),
    [iotasub] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [prk1u8c] INT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hfuncdet')
BEGIN

CREATE TABLE [hfuncdet] (
    [hfunc] NVARCHAR(1),
    [lxcat] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bdfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [hfuncpol] INT,
    [hfuncpol2] INT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp_predpos')
BEGIN

CREATE TABLE [adjtyp_predpos] (
    [adjtyp] NVARCHAR(1),
    [predpos] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexemev')
BEGIN

CREATE TABLE [lexemev] (
    [lemma] NVARCHAR(26),
    [uk1lex] INT,
    [verbtype] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [sslemma] NVARCHAR(26),
    [transitpct] INT,
    [genobpct] INT,
    [totcoded] INT,
    [pctcmpl] INT,
    [cnt] BIGINT,
    [cmplcnt] BIGINT,
    [voica] INT,
    [voicm] INT,
    [voicmwo2] INT,
    [voicp] INT,
    [lexart] NVARCHAR(4),
    [lemvoic] NVARCHAR(1),
    [lemvoic2] NVARCHAR(1),
    [linkv] NVARCHAR(1),
    [uk1lexv] INT,
    [persubj] NVARCHAR(1),
    [bitranslem] BIT,
    [passiddo] BIT,
    [disctyp1] NVARCHAR(1),
    [disclem] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clitic')
BEGIN

CREATE TABLE [clitic] (
    [iacctyp] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [mlemma] NVARCHAR(26),
    [lstword] NVARCHAR(26),
    [clitic] NVARCHAR(26),
    [cacctyp] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcsmpl')
BEGIN

CREATE TABLE [ptcsmpl] (
    [ptcmslemma] NVARCHAR(26),
    [btype] NVARCHAR(2),
    [trunk] NVARCHAR(22),
    [mart] NVARCHAR(4),
    [ppart] NVARCHAR(1),
    [subdecl3g] NVARCHAR(2),
    [cjug] NVARCHAR(1),
    [ppmslemma] NVARCHAR(26),
    [ptcdomain] NVARCHAR(3),
    [uk1ppsmpl] INT,
    [uk1ptcsmpl] INT,
    [uk1pi] INT,
    [uk1btypdcl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'spart')
BEGIN

CREATE TABLE [spart] (
    [spart1] NVARCHAR(1),
    [spart] NVARCHAR(1),
    [cnt] BIGINT,
    [mdescr] NVARCHAR(120),
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dusc')
BEGIN

CREATE TABLE [dusc] (
    [dusc] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [usctyp] NVARCHAR(1),
    [lxcat] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'drgoals')
BEGIN

CREATE TABLE [drgoals] (
    [goalnum] INT,
    [comment] NVARCHAR(MAX),
    [goal] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxval')
BEGIN

CREATE TABLE [syntxval] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(20),
    [colval] NVARCHAR(20),
    [colvaln] INT,
    [collen] INT,
    [sqlnum] INT,
    [rulnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fpair')
BEGIN

CREATE TABLE [fpair] (
    [fpair] NVARCHAR(2),
    [dfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvfcoltyp2')
BEGIN

CREATE TABLE [vvfcoltyp2] (
    [vvfcoltyp2] NVARCHAR(3),
    [vvtype1] NVARCHAR(1),
    [coltype2] NVARCHAR(1),
    [acoltype] NVARCHAR(1),
    [emptyval] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'extension')
BEGIN

CREATE TABLE [extension] (
    [filnam] NVARCHAR(20),
    [ukfk] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [uknum] INT,
    [ukwhere] NVARCHAR(100),
    [vvtype] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verbtyp')
BEGIN

CREATE TABLE [verbtyp] (
    [lemma] NVARCHAR(26),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctyps')
BEGIN

CREATE TABLE [iacctyps] (
    [iacctyps] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nextunit')
BEGIN

CREATE TABLE [nextunit] (
    [nextunit] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colvalcx')
BEGIN

CREATE TABLE [colvalcx] (
    [colnam] NVARCHAR(30),
    [valcx] NVARCHAR(10),
    [vcxdescr] NVARCHAR(100)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'diacrit6')
BEGIN

CREATE TABLE [diacrit6] (
    [diacrit6] NVARCHAR(6),
    [fgacc] NVARCHAR(1),
    [gcaccpos] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [gcaccpos2] NVARCHAR(1),
    [gcelision] NVARCHAR(1),
    [gccrasis] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ukdecode')
BEGIN

CREATE TABLE [ukdecode] (
    [colnam_a] NVARCHAR(30),
    [filnam] NVARCHAR(30),
    [uknum] INT,
    [colnam_b] NVARCHAR(30),
    [cnt] BIGINT,
    [ukwhere] NVARCHAR(100),
    [uktyp] NVARCHAR(1),
    [ukcols] NVARCHAR(70),
    [decode] NVARCHAR(30)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'thraxclass')
BEGIN

CREATE TABLE [thraxclass] (
    [thraxclass] NVARCHAR(1),
    [thclassnam] NVARCHAR(20),
    [nomclass] NVARCHAR(1),
    [decld] NVARCHAR(1),
    [cjugv] NVARCHAR(1),
    [m4class] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpreport2')
BEGIN

CREATE TABLE [cnstpreport2] (
    [report] NVARCHAR(5),
    [cnstnum] INT,
    [cnstpart] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1cnstp] INT,
    [prk1cnstr2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refid')
BEGIN

CREATE TABLE [refid] (
    [refid] INT,
    [exhaustv] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemma_alias')
BEGIN

CREATE TABLE [lemma_alias] (
    [lemma] NVARCHAR(26),
    [lemma2] NVARCHAR(26),
    [equalt] NVARCHAR(1),
    [lxclass] NVARCHAR(1),
    [lxclass2] NVARCHAR(1),
    [prk1lemal] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systcolfil')
BEGIN

CREATE TABLE [systcolfil] (
    [systcol] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [prk1scf] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btypesubdecl3g')
BEGIN

CREATE TABLE [btypesubdecl3g] (
    [btype] NVARCHAR(2),
    [subdecl3g] NVARCHAR(2),
    [class] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1btypdcl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'phras2')
BEGIN

CREATE TABLE [phras2] (
    [phras2] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [rclass] NVARCHAR(12),
    [sclass] NVARCHAR(12),
    [dfunc] NVARCHAR(1),
    [inf] NVARCHAR(1),
    [sclaustyp] NVARCHAR(5),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl')
BEGIN

CREATE TABLE [mlxdecl] (
    [mlxdecl] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [decllist] NVARCHAR(40),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxtopic')
BEGIN

CREATE TABLE [syntxtopic] (
    [sqlnum] INT,
    [condreq] NVARCHAR(1),
    [topic] NVARCHAR(50)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negreltyp')
BEGIN

CREATE TABLE [negreltyp] (
    [negreltyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [neghdescr] NVARCHAR(25),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX),
    [nrtypsql] NVARCHAR(MAX),
    [nrtypsql1] NVARCHAR(MAX),
    [nrtypsql2] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ehfuncderiv2')
BEGIN

CREATE TABLE [ehfuncderiv2] (
    [alxcat] NVARCHAR(1),
    [blxcat] NVARCHAR(1),
    [aclass] NVARCHAR(1),
    [bclass] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bdfunc] NVARCHAR(1),
    [ehfunc] NVARCHAR(1),
    [matched] NVARCHAR(1),
    [hfuncpol2] INT,
    [hfuncexcep] INT,
    [hfuncnorm] INT,
    [cnt] BIGINT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'skind')
BEGIN

CREATE TABLE [skind] (
    [seq] INT,
    [verse] NVARCHAR(7),
    [cword] NVARCHAR(26),
    [class] NVARCHAR(1),
    [upfunc] NVARCHAR(1),
    [art] NVARCHAR(1),
    [recnum] INT,
    [recnum2] INT,
    [jppos11] INT,
    [jppos12] INT,
    [art1] INT,
    [art2] INT,
    [j11] INT,
    [j12] INT,
    [j21] INT,
    [j22] INT,
    [jppos21] INT,
    [jppos22] INT,
    [irreg11] INT,
    [irreg12] INT,
    [irreg21] INT,
    [irreg22] INT,
    [irreg1typ] NVARCHAR(1),
    [irreg2typ] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [sslemma] NVARCHAR(26),
    [skind] INT,
    [skindj1] INT,
    [skindj2] INT,
    [skindpp1] INT,
    [skindpp2] INT,
    [skind5] INT,
    [skind6] INT,
    [genpos1] INT,
    [genpos2] INT,
    [popro1] INT,
    [popro2] INT,
    [genpred1] INT,
    [genpred2] INT,
    [popropred1] INT,
    [popropred2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'enclinktyp')
BEGIN

CREATE TABLE [enclinktyp] (
    [enclinktyp] INT,
    [descr] NVARCHAR(80),
    [iacctyp] NVARCHAR(1),
    [enclinktp0] NVARCHAR(1),
    [iacctyp2] NVARCHAR(1),
    [caraptyp7] NVARCHAR(1),
    [accrul2] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl')
BEGIN

CREATE TABLE [subdecl] (
    [decl] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [gends] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [classes] NVARCHAR(8),
    [class] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [mlemma] NVARCHAR(26),
    [mlemma2] NVARCHAR(26),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppstemtyp')
BEGIN

CREATE TABLE [ppstemtyp] (
    [ppstemtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'foxprogreekkey')
BEGIN

CREATE TABLE [foxprogreekkey] (
    [greekkey] NVARCHAR(1),
    [asciichar] NVARCHAR(1),
    [uniqappear] NVARCHAR(1),
    [asciinum] INT,
    [keyname] NVARCHAR(30),
    [greeknum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstmenu')
BEGIN

CREATE TABLE [cnstmenu] (
    [cnstsnum] INT,
    [roword3] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [filnam] NVARCHAR(20),
    [fkeynam] NVARCHAR(8),
    [cursornam] NVARCHAR(20)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'outdescr')
BEGIN

CREATE TABLE [outdescr] (
    [outnum] INT,
    [descr] NVARCHAR(80),
    [val1] NVARCHAR(1),
    [colnam] NVARCHAR(30),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stnst')
BEGIN

CREATE TABLE [stnst] (
    [stnst] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [stnstm] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prefix_lxprefix')
BEGIN

CREATE TABLE [prefix_lxprefix] (
    [lxprefix] NVARCHAR(12),
    [prefix] NVARCHAR(18),
    [slxprefix] NVARCHAR(12),
    [comment] NVARCHAR(MAX),
    [prefexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1prefx] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'artic')
BEGIN

CREATE TABLE [artic] (
    [artic] NVARCHAR(1),
    [adescr] NVARCHAR(80),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negmorul')
BEGIN

CREATE TABLE [negmorul] (
    [negmorul] NVARCHAR(1),
    [sqlnum] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filtyp')
BEGIN

CREATE TABLE [filtyp] (
    [filtype] NVARCHAR(1),
    [filtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [coltopic] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype_vvrlabltyp')
BEGIN

CREATE TABLE [vvtype_vvrlabltyp] (
    [vvtype] NVARCHAR(1),
    [vvrlabltyp] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'replicen')
BEGIN

CREATE TABLE [replicen] (
    [replicen] NVARCHAR(6),
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemreport')
BEGIN

CREATE TABLE [lemreport] (
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [report] NVARCHAR(5),
    [uk1lemrep] INT,
    [uk1lex] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mslxdecl')
BEGIN

CREATE TABLE [mslxdecl] (
    [mslxdecl] NVARCHAR(2),
    [mdecl] NVARCHAR(1),
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'term_comparison')
BEGIN

CREATE TABLE [term_comparison] (
    [terms] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [prk1trmc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acdfunc')
BEGIN

CREATE TABLE [acdfunc] (
    [acdfunc] NVARCHAR(1),
    [ac] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [xhfunc] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [repder4] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rtreeoutlin')
BEGIN

CREATE TABLE [rtreeoutlin] (
    [rord] NVARCHAR(9),
    [lev] INT,
    [acfpair] NVARCHAR(2),
    [dfunc] NVARCHAR(1),
    [hgrel] NVARCHAR(5),
    [grel] NVARCHAR(5),
    [report] NVARCHAR(5),
    [rtreedescr] NVARCHAR(100),
    [cnt] BIGINT,
    [rtreenum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltopic')
BEGIN

CREATE TABLE [coltopic] (
    [coltopic1] NVARCHAR(1),
    [coltopic] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT,
    [fcnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpoloutlinsqlnum')
BEGIN

CREATE TABLE [codpoloutlinsqlnum] (
    [cord] NVARCHAR(9),
    [lev] INT,
    [hcodpolnum] INT,
    [codpolnum] INT,
    [poldescr] NVARCHAR(100),
    [sqlnum] INT,
    [into] NVARCHAR(50),
    [validate] NVARCHAR(1),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bsrelder2')
BEGIN

CREATE TABLE [bsrelder2] (
    [bsrelder] NVARCHAR(5),
    [colnam] NVARCHAR(10),
    [srelord] INT,
    [prk1bsrl2] INT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexdif')
BEGIN

CREATE TABLE [lexdif] (
    [contrast] NVARCHAR(1),
    [lexdif] NVARCHAR(2),
    [ldescr] NVARCHAR(40),
    [lemprofils] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gnt')
BEGIN

CREATE TABLE [gnt] (
    [bkchapvers] NVARCHAR(7),
    [word] NVARCHAR(20),
    [lemma] NVARCHAR(26),
    [class] NVARCHAR(1),
    [gntnum] INT,
    [hdptr] INT,
    [report] NVARCHAR(5),
    [grel] NVARCHAR(5),
    [claustyp] NVARCHAR(5),
    [fragment] NVARCHAR(1),
    [semfunc] NVARCHAR(5),
    [argum] NVARCHAR(1),
    [mclauftyp] NVARCHAR(1),
    [bk] INT,
    [senp] INT,
    [period] INT,
    [kaigrp] INT,
    [distlhd] NVARCHAR(1),
    [distldep] NVARCHAR(1),
    [rptr] INT,
    [srcptr] INT,
    [refrel] NVARCHAR(5),
    [anaclass] NVARCHAR(1),
    [srcclass] NVARCHAR(1),
    [osrcclass] NVARCHAR(1),
    [osrcptr] INT,
    [osrc] NVARCHAR(26),
    [derel] NVARCHAR(5),
    [drel] NVARCHAR(5),
    [dsrc] NVARCHAR(26),
    [eptr] INT,
    [erel] NVARCHAR(5),
    [esrc] NVARCHAR(26),
    [emos] INT,
    [eref] NVARCHAR(1),
    [isrc] NVARCHAR(26),
    [refadv] INT,
    [octhanptr] INT,
    [autopt] NVARCHAR(3),
    [eqptr] INT,
    [qnot] NVARCHAR(1),
    [eqptr2] INT,
    [ipers] NVARCHAR(10),
    [ipersalt] NVARCHAR(15),
    [predtyp2] INT,
    [chiefpd] INT,
    [ellips] NVARCHAR(1),
    [point2] INT,
    [point3] INT,
    [eljust] NVARCHAR(5),
    [seq] INT,
    [longbrac] NVARCHAR(1),
    [rn] INT,
    [gntnum2] INT,
    [gntnum3] INT,
    [transform] NVARCHAR(1),
    [bcverswdrn] INT,
    [tgntnum] INT,
    [ogntnum] INT,
    [gend] NVARCHAR(1),
    [gendexcep] NVARCHAR(1),
    [gendexcepo] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [numbexcep] NVARCHAR(1),
    [numbexcepo] NVARCHAR(1),
    [case] NVARCHAR(1),
    [caseder] NVARCHAR(1),
    [casedernum] INT,
    [casexcep] NVARCHAR(1),
    [casedrctyp] NVARCHAR(1),
    [casegov] NVARCHAR(1),
    [pers] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [tv] NVARCHAR(2),
    [mood] NVARCHAR(1),
    [pars7] NVARCHAR(7),
    [truepass] NVARCHAR(1),
    [lxclass] NVARCHAR(1),
    [lxcat] NVARCHAR(1),
    [hclass] NVARCHAR(1),
    [hlxcat] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [fpair] NVARCHAR(2),
    [acfpair] NVARCHAR(2),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [hcfuncset] NVARCHAR(2),
    [conjfunc] NVARCHAR(1),
    [aphmtyppos] NVARCHAR(1),
    [aphtyp] NVARCHAR(4),
    [art] NVARCHAR(1),
    [artp] NVARCHAR(1),
    [articular] INT,
    [cmprtyp] NVARCHAR(1),
    [gunitaryv] BIT,
    [marker] NVARCHAR(1),
    [mfptr] INT,
    [periodcmpl] NVARCHAR(1),
    [refcmpl] NVARCHAR(1),
    [attrscale] INT,
    [srcptr2] INT,
    [attrsjust] NVARCHAR(1),
    [pnsjust] NVARCHAR(1),
    [tisjust] NVARCHAR(1),
    [moodjust] NVARCHAR(1),
    [lexart] NVARCHAR(4),
    [interrog] NVARCHAR(1),
    [wdpunctstr] INT,
    [punctstr] NVARCHAR(3),
    [mjstructyp] NVARCHAR(2),
    [structyp] NVARCHAR(5),
    [lxstructyp] NVARCHAR(5),
    [lxacfpair] NVARCHAR(3),
    [husc] NVARCHAR(2),
    [hcusc] NVARCHAR(3),
    [dusc] NVARCHAR(2),
    [uscpair] NVARCHAR(4),
    [hconver] NVARCHAR(1),
    [is] INT,
    [iscompon] INT,
    [unit] INT,
    [unitrn] INT,
    [sect] INT,
    [senrn] INT,
    [colonseg] INT,
    [negseg] INT,
    [cluster] INT,
    [mvlev] INT,
    [clauslev] INT,
    [rank] INT,
    [sibrn] INT,
    [kairn] INT,
    [sectinis] INT,
    [isrn] INT,
    [mvptr] INT,
    [mcptr] INT,
    [upper] NVARCHAR(1),
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(4),
    [jsanintran] NVARCHAR(1),
    [iacctyp] NVARCHAR(1),
    [ntword] NVARCHAR(26),
    [cnsttriggr] INT,
    [sen] INT,
    [senpq] INT,
    [depcnt] INT,
    [svcord] NVARCHAR(4),
    [vpfcord] NVARCHAR(6),
    [prepprfx] NVARCHAR(1),
    [ppto] NVARCHAR(1),
    [pptoex] NVARCHAR(1),
    [reflex] BIT,
    [uk1lex] INT,
    [uk1repcc] INT,
    [uk1ssmpl] INT,
    [uk1pi] INT,
    [uk1repsem] INT,
    [uk1lgovop] INT,
    [uk1ppla] INT,
    [uk1lrs] INT,
    [uk1hlrs] INT,
    [uk1pkg] INT,
    [uk1hllrs] INT,
    [uk1lopcrs] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'represol2')
BEGIN

CREATE TABLE [represol2] (
    [represol] INT,
    [represol2] INT,
    [descr] NVARCHAR(80),
    [acfpair] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rel2fields')
BEGIN

CREATE TABLE [rel2fields] (
    [rel2] INT,
    [colnam] NVARCHAR(30),
    [rel2vald] NVARCHAR(1),
    [rel2valh] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asmpos')
BEGIN

CREATE TABLE [asmpos] (
    [asmpos] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subsartm')
BEGIN

CREATE TABLE [subsartm] (
    [subsartm] NVARCHAR(1),
    [subsartmen] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'setting_option_ideas')
BEGIN

CREATE TABLE [setting_option_ideas] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1soi] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prepcase')
BEGIN

CREATE TABLE [prepcase] (
    [lemprofil] NVARCHAR(23),
    [case] NVARCHAR(1),
    [compl] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'drsen')
BEGIN

CREATE TABLE [drsen] (
    [bk] INT,
    [period] INT,
    [drsen] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'unmatchedreports')
BEGIN

CREATE TABLE [unmatchedreports] (
    [reporth] NVARCHAR(5),
    [reportd] NVARCHAR(5),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'erel')
BEGIN

CREATE TABLE [erel] (
    [erel] NVARCHAR(5),
    [descrip] NVARCHAR(120),
    [stage] INT,
    [stagenam] NVARCHAR(16),
    [sep] NVARCHAR(1),
    [anaclass] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [pctingcver] DECIMAL(4,1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportcnstnum')
BEGIN

CREATE TABLE [reportcnstnum] (
    [report] NVARCHAR(5),
    [cnstnum] INT,
    [prk1rcnst] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btype')
BEGIN

CREATE TABLE [btype] (
    [btype1] NVARCHAR(1),
    [btype] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [subdecl3g] NVARCHAR(2),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [uk1btypdcl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cat')
BEGIN

CREATE TABLE [cat] (
    [lxcat] NVARCHAR(1),
    [fcat] NVARCHAR(1),
    [lxcatname] NVARCHAR(14),
    [fcatname] NVARCHAR(14),
    [cattyp] NVARCHAR(12),
    [inflected] NVARCHAR(1),
    [ihfunc] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acfpair')
BEGIN

CREATE TABLE [acfpair] (
    [acfpair] NVARCHAR(2),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [fpair] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX),
    [acfpairder] NVARCHAR(MAX),
    [comment2] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualfkeyreject')
BEGIN

CREATE TABLE [dualfkeyreject] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [colnam] NVARCHAR(10),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10),
    [ukcols] NVARCHAR(100),
    [cnt] BIGINT,
    [uknum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rtree')
BEGIN

CREATE TABLE [rtree] (
    [acfpair] NVARCHAR(2),
    [dfunc] NVARCHAR(1),
    [hgrel] NVARCHAR(5),
    [grel] NVARCHAR(5),
    [report] NVARCHAR(5),
    [rtredescr] NVARCHAR(100),
    [rord] NVARCHAR(9),
    [lev] INT,
    [hrtreenum] INT,
    [rtreenum] INT,
    [fixedord] INT,
    [rtreeord] NVARCHAR(1),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pconjunct')
BEGIN

CREATE TABLE [pconjunct] (
    [senp] INT,
    [hdptr] INT,
    [kairep] NVARCHAR(5),
    [hdptr2] INT,
    [kaigrp] INT,
    [gntnum] INT,
    [roword7] INT,
    [uk1pkg] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stdm')
BEGIN

CREATE TABLE [stdm] (
    [stdm] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qstructyp')
BEGIN

CREATE TABLE [qstructyp] (
    [qstructyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [mclauftyp] NVARCHAR(1),
    [report] NVARCHAR(5),
    [fragment] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negtypreport')
BEGIN

CREATE TABLE [negtypreport] (
    [negtyp] NVARCHAR(1),
    [rbneg] NVARCHAR(1),
    [report] NVARCHAR(5),
    [upfunc] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldeclgend')
BEGIN

CREATE TABLE [eldeclgend] (
    [eldecl] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [cnt] BIGINT,
    [pct] INT,
    [mlxdeclgnd] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mscjugpprt')
BEGIN

CREATE TABLE [mscjugpprt] (
    [mscjug] NVARCHAR(3),
    [cjug] NVARCHAR(1),
    [cnt] BIGINT,
    [mscjugpprt] NVARCHAR(4),
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colvalc1')
BEGIN

CREATE TABLE [colvalc1] (
    [colnam] NVARCHAR(30),
    [valc1] NVARCHAR(1),
    [vc1descr] NVARCHAR(100),
    [comment] NVARCHAR(MAX),
    [valord] INT,
    [cntincol] BIGINT,
    [pctincol] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'notes')
BEGIN

CREATE TABLE [notes] (
    [bkchapvers] NVARCHAR(7),
    [ndescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [resolved] NVARCHAR(1),
    [gntnuma] INT,
    [gntnumb] INT,
    [gntnumc] INT,
    [elgntnum] INT,
    [refgntnum] INT,
    [otodif] NVARCHAR(1),
    [leedydif] NVARCHAR(1),
    [cc] INT,
    [senp] INT,
    [prk1notes] INT,
    [artsql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rulnumsql')
BEGIN

CREATE TABLE [rulnumsql] (
    [rulnumsql] INT,
    [rulnum] INT,
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mencnst')
BEGIN

CREATE TABLE [mencnst] (
    [mencnst] NVARCHAR(1),
    [mencnst1] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mctypmood')
BEGIN

CREATE TABLE [mctypmood] (
    [mctypmood] NVARCHAR(2),
    [mclauftyp] NVARCHAR(1),
    [mood] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chapsen')
BEGIN

CREATE TABLE [chapsen] (
    [bk] INT,
    [bkchap] NVARCHAR(4),
    [senp] INT,
    [chapsen] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxsqloutlin')
BEGIN

CREATE TABLE [syntxsqloutlin] (
    [fcdescr] NVARCHAR(123),
    [fcnum] INT,
    [hfcnum] INT,
    [ordfactor] NVARCHAR(9),
    [lev] INT,
    [relord] INT,
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infltyp')
BEGIN

CREATE TABLE [infltyp] (
    [infltyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [m4class] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subordmoodexcep')
BEGIN

CREATE TABLE [subordmoodexcep] (
    [excnt] INT,
    [totcoded] INT,
    [pctrule] DECIMAL,
    [lemma] NVARCHAR(26),
    [mood] NVARCHAR(1),
    [gntnum] INT,
    [subgntnum] INT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'illustrations')
BEGIN

CREATE TABLE [illustrations] (
    [bkchapvers] NVARCHAR(7),
    [illustrat] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1illus] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'redundold')
BEGIN

CREATE TABLE [redundold] (
    [skip] NVARCHAR(1),
    [pfilnam] NVARCHAR(20),
    [uknum] INT,
    [cfilnam] NVARCHAR(20),
    [inst] INT,
    [colnam] NVARCHAR(10),
    [compord] INT,
    [pcolnam] NVARCHAR(10),
    [ccolnam] NVARCHAR(10),
    [mkcolcnt] BIGINT,
    [str] NVARCHAR(150),
    [redunsql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [roword3] INT,
    [errcnt] INT,
    [hitcnt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramtaggntnum')
BEGIN

CREATE TABLE [gramtaggntnum] (
    [gramtag] INT,
    [gntnum2] INT,
    [gntnum] INT,
    [senp] INT,
    [bkchapvers] NVARCHAR(7),
    [prk1gcnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'grelation')
BEGIN

CREATE TABLE [grelation] (
    [reltyp] NVARCHAR(2),
    [syst] NVARCHAR(1),
    [colnam] NVARCHAR(10),
    [filnam] NVARCHAR(20),
    [comment] NVARCHAR(MAX),
    [descrip] NVARCHAR(120),
    [sqlnumlist] NVARCHAR(80),
    [roword] INT,
    [wd1colnam] NVARCHAR(10),
    [fcolnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrule')
BEGIN

CREATE TABLE [accrule] (
    [accrul0] INT,
    [accrule] INT,
    [descr] NVARCHAR(80),
    [isosyl] NVARCHAR(1),
    [cacctypse] NVARCHAR(5),
    [acctresolv] NVARCHAR(1),
    [gntcnt] BIGINT,
    [inflcnt] BIGINT,
    [gntpct] INT,
    [inflpct] INT,
    [comment] NVARCHAR(MAX),
    [accesql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prefixes')
BEGIN

CREATE TABLE [prefixes] (
    [lxprefix] NVARCHAR(12),
    [prefix] NVARCHAR(18),
    [slxprefix] NVARCHAR(12),
    [comment] NVARCHAR(MAX),
    [prefexcep] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1prefx] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'redefines')
BEGIN

CREATE TABLE [redefines] (
    [colnam1] NVARCHAR(10),
    [bytepos] INT,
    [colnam] NVARCHAR(10),
    [prk1dedef] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ebookidea')
BEGIN

CREATE TABLE [ebookidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1ebook] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qmarkxr')
BEGIN

CREATE TABLE [qmarkxr] (
    [qmarkxr] INT,
    [qmark] INT,
    [mgntnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sprep')
BEGIN

CREATE TABLE [sprep] (
    [sprep] NVARCHAR(4),
    [slxprefix] NVARCHAR(12)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colnampair')
BEGIN

CREATE TABLE [colnampair] (
    [ccolnam] NVARCHAR(10),
    [pcolnam] NVARCHAR(10),
    [crelrank] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxreq')
BEGIN

CREATE TABLE [syntxreq] (
    [overnum] INT,
    [condition] NVARCHAR(65),
    [req] NVARCHAR(80),
    [ord1] INT,
    [ord2] INT,
    [ord3] INT,
    [sqlnum] INT,
    [prk1sntxr] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btype_subdecl3g')
BEGIN

CREATE TABLE [btype_subdecl3g] (
    [subdecl3g] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [class] NVARCHAR(1),
    [cnt] BIGINT,
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [backexcep] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fivecat')
BEGIN

CREATE TABLE [fivecat] (
    [hfunc] NVARCHAR(1),
    [lxcat] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [ehfunc] NVARCHAR(1),
    [ihfunc] NVARCHAR(1),
    [ihfunc2] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tbl447')
BEGIN

CREATE TABLE [tbl447] (
    [dnrole] NVARCHAR(1),
    [uprole] NVARCHAR(1),
    [fprofil] NVARCHAR(3),
    [dncat] NVARCHAR(1),
    [dnfunc] NVARCHAR(1),
    [upfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [min_report] NVARCHAR(5),
    [max_report] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkr')
BEGIN

CREATE TABLE [fkr] (
    [filnam] NVARCHAR(20),
    [fk] NVARCHAR(10),
    [fcolnum] INT,
    [pfilnam] NVARCHAR(20),
    [puk] NVARCHAR(10),
    [uk1ukcoln] INT,
    [fkrtyp] NVARCHAR(1),
    [uk1fkr] INT,
    [emptyval] NVARCHAR(1),
    [cnt] BIGINT,
    [fork2] INT,
    [fkrsql] NVARCHAR(MAX),
    [errcnt] INT,
    [fkrall] BIT,
    [fkrallsql] NVARCHAR(MAX),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'outlab')
BEGIN

CREATE TABLE [outlab] (
    [outlab] INT,
    [descrnu] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prepform')
BEGIN

CREATE TABLE [prepform] (
    [pref] NVARCHAR(12),
    [steminit] NVARCHAR(1),
    [prepinit] NVARCHAR(10),
    [sprep] NVARCHAR(4),
    [preftyp] NVARCHAR(1),
    [prefix] NVARCHAR(12),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sect')
BEGIN

CREATE TABLE [sect] (
    [unit] INT,
    [sectinis] INT,
    [sect] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstfallthru')
BEGIN

CREATE TABLE [cnstfallthru] (
    [cnstnum] INT,
    [cnstnum2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iscompon')
BEGIN

CREATE TABLE [iscompon] (
    [is] INT,
    [iscompon] INT,
    [hcgntnum] INT,
    [hddepcomp] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxdtrmtyp2')
BEGIN

CREATE TABLE [lxdtrmtyp2] (
    [lxdtrmtyp] INT,
    [repset] NVARCHAR(5),
    [manyone] NVARCHAR(1),
    [cnt] BIGINT,
    [uk1lxdtrm2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrows')
BEGIN

CREATE TABLE [cnstrows] (
    [cnstrow] INT,
    [cnstnum] INT,
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pkaigrp')
BEGIN

CREATE TABLE [pkaigrp] (
    [senp] INT,
    [hdptr] INT,
    [kairep] NVARCHAR(5),
    [hdptr2] INT,
    [cnt] BIGINT,
    [subgrps] BIGINT,
    [pkaigrptyp] NVARCHAR(1),
    [uk1pkg] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uscattr5_synopsis')
BEGIN

CREATE TABLE [uscattr5_synopsis] (
    [lxcat] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [osc] NVARCHAR(1),
    [prk1synops] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxstructyp')
BEGIN

CREATE TABLE [lxstructyp] (
    [lxstructyp] NVARCHAR(5),
    [lxcat] NVARCHAR(1),
    [acdfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [dhcfunc] NVARCHAR(1),
    [nhcfunc] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [dusc] NVARCHAR(2),
    [hcusc] NVARCHAR(3),
    [acfpair] NVARCHAR(2),
    [fpair] NVARCHAR(2),
    [hcfuncset] NVARCHAR(2),
    [lxacfpair] NVARCHAR(3),
    [cnt] BIGINT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ehfuncderiv')
BEGIN

CREATE TABLE [ehfuncderiv] (
    [lxcat] NVARCHAR(1),
    [adfunc] NVARCHAR(1),
    [bdfunc] NVARCHAR(1),
    [ehfunc] NVARCHAR(1),
    [hfuncpol] INT,
    [cnt] BIGINT,
    [matched] NVARCHAR(1),
    [hfuncset] INT,
    [nhfuncset] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemprofil')
BEGIN

CREATE TABLE [lemprofil] (
    [lemprofil] NVARCHAR(23),
    [lemma] NVARCHAR(23),
    [cnt] BIGINT,
    [upper] NVARCHAR(1),
    [empt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pparthdwd_orig')
BEGIN

CREATE TABLE [pparthdwd_orig] (
    [lemprofilo] NVARCHAR(23),
    [lemprofil] NVARCHAR(23),
    [cjug] NVARCHAR(1),
    [ppart] NVARCHAR(1),
    [ptrunk] NVARCHAR(22),
    [pparthdwd] NVARCHAR(20),
    [ppprofil] NVARCHAR(7),
    [cnt] BIGINT,
    [typ1] NVARCHAR(1),
    [lxprefix] NVARCHAR(10),
    [lxprefix2] NVARCHAR(10),
    [lxprefix3] NVARCHAR(10),
    [recn] INT,
    [prep1] NVARCHAR(4)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtypeobs')
BEGIN

CREATE TABLE [vvtypeobs] (
    [vvtype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [acoltype] NVARCHAR(1),
    [vvuk] NVARCHAR(1),
    [vv1tab] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [vvchild] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [wholesql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [errcnt] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8')
BEGIN

CREATE TABLE [utf8] (
    [cd1] INT,
    [cd2] INT,
    [cd3] INT,
    [letternam] NVARCHAR(80),
    [unicode] NVARCHAR(4),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [final] NVARCHAR(1),
    [unused] NVARCHAR(1),
    [breather] NVARCHAR(1),
    [iotasub] NVARCHAR(1),
    [tonic] NVARCHAR(1),
    [utf8] NVARCHAR(3),
    [cr1] NVARCHAR(1),
    [cr2] NVARCHAR(1),
    [cr3] NVARCHAR(1),
    [hx1] NVARCHAR(1),
    [hx2] NVARCHAR(1),
    [hx3] NVARCHAR(1),
    [hx4] NVARCHAR(1),
    [hx5] NVARCHAR(1),
    [hx6] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntnumcomment')
BEGIN

CREATE TABLE [gntnumcomment] (
    [bkchapvers] NVARCHAR(7),
    [gntnum] INT,
    [ellips] NVARCHAR(1),
    [negmo] NVARCHAR(1),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'period')
BEGIN

CREATE TABLE [period] (
    [bk] INT,
    [period] INT,
    [periodcmpl] NVARCHAR(1),
    [cmpl1stdat] DATE,
    [refcmpl] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'anclins')
BEGIN

CREATE TABLE [anclins] (
    [anclin] INT,
    [ancpair] INT,
    [fkey1col] INT,
    [prk1anclin] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eljust')
BEGIN

CREATE TABLE [eljust] (
    [eljust] NVARCHAR(5),
    [descrip] NVARCHAR(120),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'trunk')
BEGIN

CREATE TABLE [trunk] (
    [trunk] NVARCHAR(22),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corresp')
BEGIN

CREATE TABLE [corresp] (
    [gntnum] INT,
    [subgntnum] INT,
    [report] NVARCHAR(5),
    [prox] NVARCHAR(1),
    [prk1corsp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sctpattern')
BEGIN

CREATE TABLE [sctpattern] (
    [sctpattern] NVARCHAR(7),
    [interrupt] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrfilter2')
BEGIN

CREATE TABLE [scrfilter2] (
    [acfpair] NVARCHAR(2),
    [grel] NVARCHAR(5),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [lemma] NVARCHAR(26),
    [dfunc] NVARCHAR(1),
    [class] NVARCHAR(1),
    [lxclass] NVARCHAR(1),
    [lxcat] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxctrl')
BEGIN

CREATE TABLE [syntxctrl] (
    [recnum] INT,
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refcmpl')
BEGIN

CREATE TABLE [refcmpl] (
    [vers1] NVARCHAR(7),
    [vers2] NVARCHAR(7),
    [bk] INT,
    [period1] INT,
    [period2] INT,
    [firstcmpl] DATE
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'halfin')
BEGIN

CREATE TABLE [halfin] (
    [halfin] NVARCHAR(20),
    [comment] NVARCHAR(MAX),
    [curdate] DATE
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'versesql')
BEGIN

CREATE TABLE [versesql] (
    [bkchapvers] NVARCHAR(7),
    [vs] INT,
    [comment] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [comment2] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btypemlxdecl')
BEGIN

CREATE TABLE [btypemlxdecl] (
    [btype] NVARCHAR(2),
    [mlxdecl] NVARCHAR(2),
    [class] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [uk1btypdcl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systm')
BEGIN

CREATE TABLE [systm] (
    [systm] NVARCHAR(20),
    [comment] NVARCHAR(MAX),
    [runflow] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportrepset')
BEGIN

CREATE TABLE [reportrepset] (
    [report] NVARCHAR(5),
    [repset] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exfields')
BEGIN

CREATE TABLE [exfields] (
    [sqlnum] INT,
    [excod] NVARCHAR(1),
    [exfields] NVARCHAR(20),
    [sqltyp] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acccsect')
BEGIN

CREATE TABLE [acccsect] (
    [acccsect] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [inflcnt] BIGINT,
    [inflpct] DECIMAL(4,1),
    [gntcnt] BIGINT,
    [gntpct] DECIMAL(4,1),
    [acccsectql] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'advtype')
BEGIN

CREATE TABLE [advtype] (
    [advtype1] NVARCHAR(1),
    [advtype] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'excod')
BEGIN

CREATE TABLE [excod] (
    [excod] NVARCHAR(1),
    [excodnam] NVARCHAR(50)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrctrlkeys')
BEGIN

CREATE TABLE [scrctrlkeys] (
    [comment] NVARCHAR(MAX),
    [cnstmenunu] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocdim1')
BEGIN

CREATE TABLE [tocdim1] (
    [tocdim1] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hfuncderiv3')
BEGIN

CREATE TABLE [hfuncderiv3] (
    [hclass] NVARCHAR(1),
    [class] NVARCHAR(1),
    [hdfunc] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [dchfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [hfunc2] NVARCHAR(1),
    [uk1deriv3] INT,
    [cnt2] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ipacctypdu')
BEGIN

CREATE TABLE [ipacctypdu] (
    [ipacctypdu] NVARCHAR(2),
    [ipacctyp] NVARCHAR(1),
    [ipacctyp2] NVARCHAR(1),
    [cnt] BIGINT,
    [inflcnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptclemmau')
BEGIN

CREATE TABLE [ptclemmau] (
    [ptclemma] NVARCHAR(26),
    [ptclemmau] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'outlev')
BEGIN

CREATE TABLE [outlev] (
    [outlev1] INT,
    [outlev2] INT,
    [outlev3] INT,
    [outlev4] INT,
    [cnstnum] INT,
    [outlevord] INT,
    [outlevuk] INT,
    [outlab1] INT,
    [outlab2] INT,
    [outlab3] INT,
    [outlab4] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppmlexeme')
BEGIN

CREATE TABLE [ppmlexeme] (
    [mslemma] NVARCHAR(26),
    [ppmlemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [ppmslemma] NVARCHAR(26),
    [uk1mlex] INT,
    [uk1ppsmpl] INT,
    [uk1ppsub] INT,
    [uk1pi] INT,
    [uk1lexv] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'transv')
BEGIN

CREATE TABLE [transv] (
    [gntnum] INT,
    [report] NVARCHAR(5),
    [subgntnum] INT,
    [relnum] NVARCHAR(1),
    [prk1transv] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntrowsource')
BEGIN

CREATE TABLE [gntrowsource] (
    [colnam] NVARCHAR(10),
    [rowsourceo] NVARCHAR(1),
    [rowsource] NVARCHAR(1),
    [ancfilnam] NVARCHAR(20),
    [sourckey] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxovervw')
BEGIN

CREATE TABLE [syntxovervw] (
    [overnum] INT,
    [topic] NVARCHAR(120),
    [comment] NVARCHAR(MAX),
    [cc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'marker')
BEGIN

CREATE TABLE [marker] (
    [marker] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstnp')
BEGIN

CREATE TABLE [cnstnp] (
    [cnstn] INT,
    [cnstnp] INT,
    [cnstnpsql] NVARCHAR(MAX),
    [descr] NVARCHAR(80),
    [revneg] BIT,
    [negallsom] NVARCHAR(1),
    [negmodet] NVARCHAR(1),
    [cnstkai] NVARCHAR(1),
    [cnstnleadp] BIT,
    [eineg] BIT,
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfcolsql')
BEGIN

CREATE TABLE [tocfcolsql] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [descr] NVARCHAR(80),
    [toccntsql] NVARCHAR(MAX),
    [pfilnam] NVARCHAR(20),
    [pcolnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul0')
BEGIN

CREATE TABLE [accrul0] (
    [accrul0] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [quantderiv] NVARCHAR(1),
    [inflcnt] BIGINT,
    [inflpct] INT,
    [gntcnt] BIGINT,
    [gntpct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstn0')
BEGIN

CREATE TABLE [cnstn0] (
    [cnstn0] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mart')
BEGIN

CREATE TABLE [mart] (
    [mart] NVARCHAR(4),
    [descr] NVARCHAR(80),
    [gend] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltyp2')
BEGIN

CREATE TABLE [coltyp2] (
    [coltyp2] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [coltyp] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rul')
BEGIN

CREATE TABLE [rul] (
    [rulnum] INT,
    [modrulmod] INT,
    [modrul] INT,
    [modruldesc] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'strucbloc')
BEGIN

CREATE TABLE [strucbloc] (
    [gntnum2] INT,
    [gntnum] INT,
    [subgntnum2] INT,
    [subgntnum] INT,
    [sctrtyp] NVARCHAR(1),
    [sctr] INT,
    [sgapjust1] INT,
    [prk1sbloc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'svcord')
BEGIN

CREATE TABLE [svcord] (
    [svcord] NVARCHAR(4),
    [descr] NVARCHAR(80),
    [svcord1] NVARCHAR(3),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxrepdtrm')
BEGIN

CREATE TABLE [lxrepdtrm] (
    [repset] NVARCHAR(5),
    [lemma] NVARCHAR(26),
    [lexart] NVARCHAR(4),
    [uk1lex] INT,
    [prk1lxrepd] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcoltype')
BEGIN

CREATE TABLE [fcoltype] (
    [fcoltype] NVARCHAR(2),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scr')
BEGIN

CREATE TABLE [scr] (
    [scrnum] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [trig] NVARCHAR(4),
    [fromfilnam] NVARCHAR(20),
    [basfilnam] NVARCHAR(20),
    [procnam] NVARCHAR(20)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nuacc_clitirreg')
BEGIN

CREATE TABLE [nuacc_clitirreg] (
    [nuacirreg] INT,
    [gntnum] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'consttyp')
BEGIN

CREATE TABLE [consttyp] (
    [consttyp] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [constprg] NVARCHAR(MAX),
    [colnam] NVARCHAR(10),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjcomp')
BEGIN

CREATE TABLE [adjcomp] (
    [transin] NVARCHAR(1),
    [ac] NVARCHAR(1),
    [adjcomp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ssmpl')
BEGIN

CREATE TABLE [ssmpl] (
    [sslemma] NVARCHAR(26),
    [ssart] NVARCHAR(4),
    [sslxclass] NVARCHAR(1),
    [mscjuga] NVARCHAR(3),
    [mscjugb] NVARCHAR(3),
    [sslxdecl1] NVARCHAR(2),
    [sslxdecl2] NVARCHAR(2),
    [ssupplet] NVARCHAR(1),
    [mid2only] NVARCHAR(1),
    [uk1ssmpl] INT,
    [uk1pi] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refrel')
BEGIN

CREATE TABLE [refrel] (
    [refrel] NVARCHAR(5),
    [descrip] NVARCHAR(120),
    [stage] INT,
    [stagenam] NVARCHAR(16),
    [sep] NVARCHAR(1),
    [anaclass] NVARCHAR(1),
    [srcclass] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [pctingcver] DECIMAL(4,1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'class')
BEGIN

CREATE TABLE [class] (
    [class] NVARCHAR(1),
    [classname] NVARCHAR(30),
    [lxclass] NVARCHAR(1),
    [moods] NVARCHAR(50),
    [latclass] NVARCHAR(1),
    [thraxclass] NVARCHAR(1),
    [persp] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT,
    [classhfunc] NVARCHAR(1),
    [classdfunc] NVARCHAR(1),
    [attrscale] INT,
    [fgclass] NVARCHAR(1),
    [classtruc] NVARCHAR(6),
    [clasphrnam] NVARCHAR(28),
    [parstyp] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cliticrul')
BEGIN

CREATE TABLE [cliticrul] (
    [cliticrul] INT,
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'deponent')
BEGIN

CREATE TABLE [deponent] (
    [deponent] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [verbtype1] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'markerold')
BEGIN

CREATE TABLE [markerold] (
    [markord1] INT,
    [markord2] INT,
    [lxclass] NVARCHAR(1),
    [upfunc] NVARCHAR(1),
    [markertyp1] NVARCHAR(1),
    [markertyp2] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [fconj] NVARCHAR(5),
    [prontyp] NVARCHAR(1),
    [interrogat] NVARCHAR(1),
    [postpos] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cjugpparthdwd')
BEGIN

CREATE TABLE [cjugpparthdwd] (
    [lemprofil] NVARCHAR(23),
    [cjug] NVARCHAR(1),
    [ppart] NVARCHAR(1),
    [pparthdwd] NVARCHAR(20),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srcclass')
BEGIN

CREATE TABLE [srcclass] (
    [srcclass] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corelev')
BEGIN

CREATE TABLE [corelev] (
    [corelev] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exhits')
BEGIN

CREATE TABLE [exhits] (
    [sqlnum] INT,
    [recnum] INT,
    [excod] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'structyp')
BEGIN

CREATE TABLE [structyp] (
    [structyp] NVARCHAR(5),
    [class] NVARCHAR(1),
    [lxstructyp] NVARCHAR(5),
    [mjstructyp] NVARCHAR(2),
    [cnt] BIGINT,
    [roword3] INT,
    [structypnm] NVARCHAR(110)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'disc')
BEGIN

CREATE TABLE [disc] (
    [discexpres] INT,
    [discstruhd] INT,
    [gntnum] INT,
    [disclev] BIGINT,
    [discnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu0')
BEGIN

CREATE TABLE [gamenu0] (
    [modrul] INT,
    [sqlnum] BIGINT,
    [gntnum] INT,
    [senp] INT,
    [gendexcep1] NVARCHAR(1),
    [gendexcep] NVARCHAR(1),
    [report] NVARCHAR(5),
    [roword] BIGINT,
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'positive')
BEGIN

CREATE TABLE [positive] (
    [positive] NVARCHAR(26)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'm4class')
BEGIN

CREATE TABLE [m4class] (
    [m4class] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [parsed] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrfilter')
BEGIN

CREATE TABLE [scrfilter] (
    [colnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subordmood')
BEGIN

CREATE TABLE [subordmood] (
    [sblemma] NVARCHAR(26),
    [uk1lex] INT,
    [excnt] INT,
    [cnt] BIGINT,
    [totcoded] INT,
    [pctrule] DECIMAL,
    [mood] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcorganizoutlin')
BEGIN

CREATE TABLE [fcorganizoutlin] (
    [fcdescr] NVARCHAR(123),
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [fcnum] INT,
    [hfcnum] INT,
    [ordfactor] NVARCHAR(9),
    [lev] INT,
    [relord] INT,
    [prk1fco] INT,
    [fctyp] NVARCHAR(50)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dterm')
BEGIN

CREATE TABLE [dterm] (
    [dterm] NVARCHAR(60),
    [definition] NVARCHAR(MAX),
    [revdate] DATE,
    [revtyp] NVARCHAR(4),
    [dtid] INT,
    [cc] INT,
    [termtyp] NVARCHAR(1),
    [import] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstfkmenu')
BEGIN

CREATE TABLE [cnstfkmenu] (
    [comment] NVARCHAR(MAX),
    [cnstmenunu] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstmast')
BEGIN

CREATE TABLE [cnstmast] (
    [cnstnum] INT,
    [cnstrule1] INT,
    [descr] NVARCHAR(80),
    [cnstkaigrp] BIT,
    [elliptcnst] BIT,
    [partcnt] INT,
    [comment] NVARCHAR(MAX),
    [commento] NVARCHAR(MAX),
    [cnsttyp] NVARCHAR(1),
    [leadprt] NVARCHAR(1),
    [regenprg] NVARCHAR(MAX),
    [kaigrpfull] NVARCHAR(1),
    [cnsttypk] NVARCHAR(1),
    [cnsttrigrs] NVARCHAR(MAX),
    [cnstprior] INT,
    [percmplreq] NVARCHAR(1),
    [negredo] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [cnstfthru] INT,
    [cnstnord] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cjug')
BEGIN

CREATE TABLE [cjug] (
    [cjug] NVARCHAR(1),
    [ppart] NVARCHAR(1),
    [cjugdescr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [miwtyp] NVARCHAR(1),
    [thematic] NVARCHAR(1),
    [roword] INT,
    [mn_sslemma] NVARCHAR(26),
    [mx_sslemma] NVARCHAR(26),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negmast')
BEGIN

CREATE TABLE [negmast] (
    [negtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pcflins')
BEGIN

CREATE TABLE [pcflins] (
    [pcflin] INT,
    [pcflinord] INT,
    [fkey1col] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ihustyp')
BEGIN

CREATE TABLE [ihustyp] (
    [ihustyp] NVARCHAR(1),
    [cnt] BIGINT,
    [ihustypnam] NVARCHAR(20),
    [conversion] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inflmorph1')
BEGIN

CREATE TABLE [inflmorph1] (
    [mword] NVARCHAR(26),
    [pars7] NVARCHAR(7),
    [lxclass] NVARCHAR(1),
    [sylword] NVARCHAR(30),
    [inflc] NVARCHAR(34),
    [cls] NVARCHAR(11),
    [ppart] NVARCHAR(1),
    [grave] NVARCHAR(1),
    [cjug] NVARCHAR(1),
    [decl] NVARCHAR(1),
    [prefix] NVARCHAR(16),
    [trunk] NVARCHAR(24),
    [back] NVARCHAR(10),
    [btype] NVARCHAR(2),
    [termin] NVARCHAR(12),
    [postcomp] NVARCHAR(8),
    [ptrunk] NVARCHAR(22),
    [eldecl] NVARCHAR(2),
    [subdecl] NVARCHAR(1),
    [bgend] NVARCHAR(1),
    [termexcep] NVARCHAR(1),
    [class] NVARCHAR(1),
    [aug] NVARCHAR(1),
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [secaug] NVARCHAR(1),
    [backexcep] NVARCHAR(1),
    [stcntx] NVARCHAR(1),
    [reces] NVARCHAR(1),
    [iword] NVARCHAR(23),
    [parsord] NVARCHAR(8)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asciimorph')
BEGIN

CREATE TABLE [asciimorph] (
    [lemmatype] NVARCHAR(15),
    [lemmatyp2] NVARCHAR(10),
    [asciiword] NVARCHAR(10),
    [utf8word] NVARCHAR(10),
    [accpos1] NVARCHAR(MAX),
    [acctyp1] NVARCHAR(MAX),
    [dieresis1] NVARCHAR(MAX),
    [breether] NVARCHAR(MAX),
    [accpos2] NVARCHAR(MAX),
    [acctyp2] NVARCHAR(MAX),
    [iotasub1] NVARCHAR(MAX),
    [iotasub2] NVARCHAR(MAX),
    [upper] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8omega2')
BEGIN

CREATE TABLE [utf8omega2] (
    [cd1] INT,
    [cd2] INT,
    [cd3] INT,
    [preacc] NVARCHAR(3),
    [utf8] NVARCHAR(3),
    [cr1] NVARCHAR(1),
    [cr2] NVARCHAR(1),
    [cr3] NVARCHAR(1),
    [gclet] NVARCHAR(1),
    [upper] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [breather] NVARCHAR(1),
    [tonic] NVARCHAR(1),
    [iotasub] NVARCHAR(1),
    [dieresis] NVARCHAR(1),
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype')
BEGIN

CREATE TABLE [vvtype] (
    [vvtype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [incolnam] NVARCHAR(1),
    [vvparsourc] NVARCHAR(1),
    [childnum] NVARCHAR(1),
    [vvuk] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tidhier')
BEGIN

CREATE TABLE [tidhier] (
    [tid] INT,
    [tid2] INT,
    [termord] NVARCHAR(1),
    [prk1tid] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramtag')
BEGIN

CREATE TABLE [gramtag] (
    [gramtag] INT,
    [gtstmt] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'report')
BEGIN

CREATE TABLE [report] (
    [report] NVARCHAR(5),
    [report2] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [rcase] NVARCHAR(1),
    [artic] NVARCHAR(1),
    [articp] NVARCHAR(1),
    [sartic] NVARCHAR(1),
    [sarticp] NVARCHAR(1),
    [ord] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [rephfunc] NVARCHAR(1),
    [grel2] NVARCHAR(5),
    [grel] NVARCHAR(5),
    [acfpair] NVARCHAR(2),
    [sclaustyp] NVARCHAR(5),
    [slinkv] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [cnt] BIGINT,
    [pct] INT,
    [kairep] NVARCHAR(5),
    [grachan] NVARCHAR(1),
    [overnum] INT,
    [frclaustyp] NVARCHAR(4),
    [adjtyp] NVARCHAR(1),
    [grel1] NVARCHAR(5),
    [hgrel] NVARCHAR(5),
    [acdfunc] NVARCHAR(1),
    [refadvsw] NVARCHAR(1),
    [reqsemfunc] NVARCHAR(1),
    [reqpnsjust] NVARCHAR(1),
    [justtyp] INT,
    [sconjunct] NVARCHAR(1),
    [rl] NVARCHAR(1),
    [sdfunc] NVARCHAR(1),
    [sdfuncnot] NVARCHAR(1),
    [coordadv] NVARCHAR(1),
    [bobliq] NVARCHAR(1),
    [decladv] NVARCHAR(1),
    [unitaryv] BIT,
    [samesubj] BIT,
    [nocmplsib] BIT,
    [nosubja] BIT,
    [elliptcnst] BIT,
    [subjao] NVARCHAR(1),
    [solrclass] NVARCHAR(1),
    [solparstyp] NVARCHAR(1),
    [predtyp] NVARCHAR(2),
    [negellip] NVARCHAR(1),
    [solhclass] NVARCHAR(1),
    [solhlxcat] NVARCHAR(1),
    [solrlemma] NVARCHAR(26),
    [reqcnst] NVARCHAR(1),
    [fpair] NVARCHAR(2),
    [roword3] INT,
    [icnt] INT,
    [sfcnt] INT,
    [sncnt] INT,
    [snvcnt] INT,
    [inf] NVARCHAR(1),
    [infreport] NVARCHAR(5),
    [spcnt] INT,
    [rfcnt] INT,
    [rncnt] INT,
    [rnvcnt] INT,
    [rpcnt] INT,
    [aphmtyppos] NVARCHAR(1),
    [rdiscours] NVARCHAR(1),
    [trupas] NVARCHAR(1),
    [rrepder] NVARCHAR(MAX),
    [rrepdersql] NVARCHAR(MAX),
    [rrepdersem] BIT,
    [rrepderex] NVARCHAR(MAX),
    [rrepderabs] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dbfcols')
BEGIN

CREATE TABLE [dbfcols] (
    [filnam] NVARCHAR(20),
    [colnam] NVARCHAR(10),
    [comment] NVARCHAR(MAX),
    [coltyp] NVARCHAR(1),
    [colwid] INT,
    [fildate] DATE,
    [systm] NVARCHAR(20),
    [delstat] NVARCHAR(1),
    [prk1dbfc] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g_termin')
BEGIN

CREATE TABLE [subdecl3g_termin] (
    [subdecl3g] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [case] NVARCHAR(1),
    [termexcep] NVARCHAR(1),
    [subdecl] NVARCHAR(2),
    [termin] NVARCHAR(12),
    [subdecl3gn] NVARCHAR(3),
    [subdecl3gt] NVARCHAR(6),
    [cnt] BIGINT,
    [pct] INT,
    [uk1subdt] INT,
    [roword3] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'drel')
BEGIN

CREATE TABLE [drel] (
    [drel] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tensmoods')
BEGIN

CREATE TABLE [tensmoods] (
    [tensmoods] NVARCHAR(6),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfind')
BEGIN

CREATE TABLE [tocfind] (
    [tocfind] NVARCHAR(7),
    [string] NVARCHAR(30)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'justreas')
BEGIN

CREATE TABLE [justreas] (
    [justtyp] INT,
    [justreas] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [determined] BIT,
    [cnt] BIGINT,
    [justsql] NVARCHAR(MAX),
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gclet')
BEGIN

CREATE TABLE [gclet] (
    [gclet] NVARCHAR(1),
    [letternam] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mv2neg')
BEGIN

CREATE TABLE [mv2neg] (
    [mv2neg] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [regensql] NVARCHAR(MAX),
    [mv2negord] INT,
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ancconcat')
BEGIN

CREATE TABLE [ancconcat] (
    [desfilnam] NVARCHAR(20),
    [ancfilnam] NVARCHAR(20),
    [anclin] INT,
    [anclin2] INT,
    [gens] INT,
    [filnam] NVARCHAR(20),
    [ancconcat] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gnttag_xref')
BEGIN

CREATE TABLE [gnttag_xref] (
    [gnttag] NVARCHAR(1),
    [gntnum] INT,
    [prk1gtxr] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'predtyp')
BEGIN

CREATE TABLE [predtyp] (
    [adjcomp] NVARCHAR(1),
    [fthruord] INT,
    [predtyp] NVARCHAR(2),
    [preddescr] NVARCHAR(75),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'completory')
BEGIN

CREATE TABLE [completory] (
    [hcadjunct] INT,
    [gntnum] INT,
    [complemtyp] NVARCHAR(1),
    [prk1compl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'astyp1')
BEGIN

CREATE TABLE [astyp1] (
    [astyp1] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gvdcc')
BEGIN

CREATE TABLE [gvdcc] (
    [grel] NVARCHAR(5),
    [verbtype] NVARCHAR(1),
    [disclem] BIT,
    [g4class] NVARCHAR(1),
    [case] NVARCHAR(1),
    [grel2det] INT,
    [grel4det] INT,
    [cnt] BIGINT,
    [gvdcc] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstidea')
BEGIN

CREATE TABLE [cnstidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1cnsti] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'osrc')
BEGIN

CREATE TABLE [osrc] (
    [osrc] NVARCHAR(26)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'unit')
BEGIN

CREATE TABLE [unit] (
    [is] INT,
    [unit] INT,
    [cnt] BIGINT,
    [hugntnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'grel1')
BEGIN

CREATE TABLE [grel1] (
    [grel1] NVARCHAR(5),
    [descr] NVARCHAR(80),
    [acdfunc] NVARCHAR(1),
    [xhfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'intimlev2')
BEGIN

CREATE TABLE [intimlev2] (
    [intimlev] NVARCHAR(1),
    [intimlev2] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [relintrng1] INT,
    [relintrng2] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpart')
BEGIN

CREATE TABLE [cnstpart] (
    [cnstpart] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemrepsem')
BEGIN

CREATE TABLE [lemrepsem] (
    [lrstyp] NVARCHAR(1),
    [lemma] NVARCHAR(26),
    [report] NVARCHAR(5),
    [semfunc] NVARCHAR(5),
    [uk1lrs] INT,
    [cnt] BIGINT,
    [uk1repsem] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pparthdwd')
BEGIN

CREATE TABLE [pparthdwd] (
    [pparthdwd] NVARCHAR(20),
    [ppart] NVARCHAR(1),
    [ssmpl] NVARCHAR(20),
    [cjug] NVARCHAR(1),
    [lemprofil] NVARCHAR(23),
    [lxprefix] NVARCHAR(12),
    [ptrunk] NVARCHAR(22),
    [vslemma] NVARCHAR(20),
    [vslemmavar] NVARCHAR(1),
    [typ13lx] NVARCHAR(3),
    [typ13] NVARCHAR(3),
    [secptrunk] NVARCHAR(1),
    [secjug] NVARCHAR(1),
    [lxcjug] NVARCHAR(3),
    [mslemma] NVARCHAR(20),
    [msacc] NVARCHAR(2),
    [mlemma] NVARCHAR(23),
    [msart] NVARCHAR(2),
    [lexart] NVARCHAR(2),
    [ppacc] NVARCHAR(2),
    [ppsmpl] NVARCHAR(20),
    [ppsacc] NVARCHAR(2)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verbtype')
BEGIN

CREATE TABLE [verbtype] (
    [verbtype1] NVARCHAR(1),
    [verbtype] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'functyp')
BEGIN

CREATE TABLE [functyp] (
    [functyp] NVARCHAR(1),
    [ftname] NVARCHAR(20),
    [descr] NVARCHAR(80),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'moodjust')
BEGIN

CREATE TABLE [moodjust] (
    [mood] NVARCHAR(1),
    [moodjust] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'augtrunk')
BEGIN

CREATE TABLE [augtrunk] (
    [ppmlemma] NVARCHAR(26),
    [ppart] NVARCHAR(1),
    [trunk] NVARCHAR(22),
    [aug] NVARCHAR(1),
    [aug1] NVARCHAR(5),
    [aug2] NVARCHAR(7),
    [augexcep] NVARCHAR(1),
    [secaug] NVARCHAR(1),
    [trunkexcep] NVARCHAR(1),
    [mlemma] NVARCHAR(26),
    [mart] NVARCHAR(4),
    [uk1mlex] INT,
    [uk1ppsub] INT,
    [uk1augt] INT,
    [uk1aug] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chiefpp')
BEGIN

CREATE TABLE [chiefpp] (
    [lemma] NVARCHAR(26),
    [plemma] NVARCHAR(26),
    [cnt] BIGINT,
    [prk1chpp] INT,
    [gov] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srel')
BEGIN

CREATE TABLE [srel] (
    [srel] NVARCHAR(5),
    [dfunc] NVARCHAR(1),
    [sreldescr] NVARCHAR(50),
    [sreltyp] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu1')
BEGIN

CREATE TABLE [gamenu1] (
    [modrulnum2] INT,
    [modruldesc] NVARCHAR(80),
    [cnt] BIGINT,
    [excep] INT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'diacrit_xref')
BEGIN

CREATE TABLE [diacrit_xref] (
    [diacrit6] NVARCHAR(6),
    [fgacc] NVARCHAR(1),
    [gcaccpos] NVARCHAR(1),
    [isubpos] NVARCHAR(1),
    [cap] NVARCHAR(1),
    [gcelision] NVARCHAR(1),
    [diaerpos] NVARCHAR(1),
    [gcaccpos2] NVARCHAR(1),
    [isubpos2] NVARCHAR(1),
    [breather] NVARCHAR(1),
    [accent] NVARCHAR(1),
    [acc1pos] INT,
    [iotaspos1] INT,
    [iotaspos2] INT,
    [upper] NVARCHAR(1),
    [dierpos] INT,
    [acc2pos] INT,
    [elision] INT,
    [cnt] BIGINT,
    [uk1diac] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pars7')
BEGIN

CREATE TABLE [pars7] (
    [parsread] NVARCHAR(6),
    [pars7] NVARCHAR(7),
    [pars7clasm] NVARCHAR(30),
    [pars7tv] NVARCHAR(20),
    [pars7gnpc] NVARCHAR(45),
    [pars7pn] NVARCHAR(25),
    [pars7gc] NVARCHAR(20),
    [cnt] BIGINT,
    [pct] INT,
    [parsord] NVARCHAR(8),
    [ppart] NVARCHAR(1),
    [parsclass] NVARCHAR(1),
    [tens] NVARCHAR(1),
    [voic] NVARCHAR(1),
    [tv] NVARCHAR(2),
    [mood] NVARCHAR(1),
    [pers] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [ptcdomain] NVARCHAR(3)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'slxprefix')
BEGIN

CREATE TABLE [slxprefix] (
    [slxprefix] NVARCHAR(12),
    [prepinit] NVARCHAR(10),
    [sprep] NVARCHAR(4),
    [sprep1] NVARCHAR(4),
    [preftyp] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wstat5')
BEGIN

CREATE TABLE [wstat5] (
    [wstatnum] INT,
    [gntnum] INT,
    [prk1ws5] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'xhfunc')
BEGIN

CREATE TABLE [xhfunc] (
    [xhfunc] NVARCHAR(1),
    [xhfuncnam] NVARCHAR(14),
    [roword] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mood')
BEGIN

CREATE TABLE [mood] (
    [mood] NVARCHAR(1),
    [moodtyp] NVARCHAR(1),
    [mdesc] NVARCHAR(20),
    [class] NVARCHAR(1),
    [cnt] BIGINT,
    [pct] INT,
    [roword] INT,
    [comment] NVARCHAR(MAX),
    [tenses] NVARCHAR(6)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qdaccrul')
BEGIN

CREATE TABLE [qdaccrul] (
    [qdaccrul0] NVARCHAR(1),
    [qdaccrul] INT,
    [qdcacctyp] NVARCHAR(1),
    [isosyl] NVARCHAR(1),
    [isomorphic] BIT,
    [descrip] NVARCHAR(120),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'topfcnum')
BEGIN

CREATE TABLE [topfcnum] (
    [topfcnum] INT,
    [descr] NVARCHAR(80),
    [fcfallthru] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fpairr')
BEGIN

CREATE TABLE [fpairr] (
    [fpairr] NVARCHAR(2),
    [upfunc] NVARCHAR(1),
    [dnfuncr] NVARCHAR(1),
    [rdescr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxsql')
BEGIN

CREATE TABLE [syntxsql] (
    [sqlnum] INT,
    [into] NVARCHAR(50),
    [errcnt] INT,
    [wholesql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [exgntnum1] NVARCHAR(8),
    [callset] NVARCHAR(8),
    [group] NVARCHAR(60),
    [excepsql] NVARCHAR(MAX),
    [perrcnt] INT,
    [periodsql] NVARCHAR(MAX),
    [sample] NVARCHAR(MAX),
    [sqlexcep] NVARCHAR(MAX),
    [fcnum] INT,
    [import] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asform')
BEGIN

CREATE TABLE [asform] (
    [iword] NVARCHAR(23),
    [lemprofil] NVARCHAR(23),
    [lexart] NVARCHAR(2),
    [decl] NVARCHAR(1),
    [ppart] NVARCHAR(1),
    [gend] NVARCHAR(1),
    [declhdwd] NVARCHAR(20),
    [parshdwd] NVARCHAR(23),
    [lxprefix] NVARCHAR(12),
    [lxproto] NVARCHAR(20),
    [lxsuffix] NVARCHAR(4),
    [cjug] NVARCHAR(1),
    [dproto] NVARCHAR(20),
    [origspel] NVARCHAR(20),
    [prefix] NVARCHAR(16),
    [trunk] NVARCHAR(24),
    [back] NVARCHAR(10),
    [termin] NVARCHAR(12),
    [postcomp] NVARCHAR(8),
    [ptrunk] NVARCHAR(22),
    [pparthdwd] NVARCHAR(20),
    [declprofil] NVARCHAR(6),
    [upper] NVARCHAR(1),
    [foreign] NVARCHAR(1),
    [cacctyp] NVARCHAR(1),
    [wlen] INT,
    [inflc] NVARCHAR(34),
    [iword2] NVARCHAR(23),
    [eldecl] NVARCHAR(2),
    [subdecl] NVARCHAR(1),
    [jsubst] NVARCHAR(1),
    [btype] NVARCHAR(2),
    [bgend] NVARCHAR(1),
    [secjug] NVARCHAR(1),
    [secptrunk] NVARCHAR(1),
    [iaccu] NVARCHAR(3),
    [termexcep] NVARCHAR(1),
    [class] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdeclback')
BEGIN

CREATE TABLE [mlxdeclback] (
    [mlxdecl] NVARCHAR(2),
    [gend] NVARCHAR(1),
    [case] NVARCHAR(1),
    [numb] NVARCHAR(1),
    [class] NVARCHAR(1),
    [cnt] BIGINT,
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [back] NVARCHAR(10),
    [backexcep] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uspair')
BEGIN

CREATE TABLE [uspair] (
    [lxcat] NVARCHAR(1),
    [dfunc] NVARCHAR(1),
    [ihfunc] NVARCHAR(1),
    [cnt] BIGINT,
    [roword] INT,
    [uk1usp] INT,
    [comment] NVARCHAR(MAX),
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rep_decision_tree')
BEGIN

CREATE TABLE [rep_decision_tree] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [rdtid] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramcord_chang')
BEGIN

CREATE TABLE [gramcord_chang] (
    [gntnum] INT,
    [gcchang] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [errororig] NVARCHAR(1),
    [prk1gcch] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocidea')
BEGIN

CREATE TABLE [tocidea] (
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [prk1toci] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'structypa')
BEGIN

CREATE TABLE [structypa] (
    [dnfunc] NVARCHAR(1),
    [dncat] NVARCHAR(1),
    [spart] NVARCHAR(1),
    [frel] NVARCHAR(2),
    [structypa] NVARCHAR(1),
    [min_grepor] NVARCHAR(5),
    [max_grepor] NVARCHAR(5),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemma1')
BEGIN

CREATE TABLE [lemma1] (
    [lemma1] NVARCHAR(26),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemdecl')
BEGIN

CREATE TABLE [lemdecl] (
    [parshdwd] NVARCHAR(23),
    [decl] NVARCHAR(1),
    [lexart] NVARCHAR(2)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'byteval')
BEGIN

CREATE TABLE [byteval] (
    [colnam] NVARCHAR(30),
    [attrnam] NVARCHAR(25),
    [bytepos] INT,
    [attrcode] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gcneg')
BEGIN

CREATE TABLE [gcneg] (
    [gntnum] INT,
    [cnstnumm] INT,
    [primneg] BIT,
    [prk1gcneg] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'punctstr')
BEGIN

CREATE TABLE [punctstr] (
    [punctstr] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [pmark] NVARCHAR(1),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxarticles')
BEGIN

CREATE TABLE [syntxarticles] (
    [article] NVARCHAR(MAX),
    [title] NVARCHAR(150),
    [prk1stxa] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verscnst')
BEGIN

CREATE TABLE [verscnst] (
    [cnstrow] INT,
    [bkvers] NVARCHAR(13),
    [senp] INT,
    [setnum] BIGINT,
    [descr] NVARCHAR(80),
    [cnstnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parttyp')
BEGIN

CREATE TABLE [parttyp] (
    [parttyp] NVARCHAR(2),
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'unitsect')
BEGIN

CREATE TABLE [unitsect] (
    [unit] INT,
    [sect] INT,
    [unitsect] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmat')
BEGIN

CREATE TABLE [lemmat] (
    [lemma] NVARCHAR(22),
    [lexdif] NVARCHAR(1),
    [fclass] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcoltypeobs')
BEGIN

CREATE TABLE [fcoltypeobs] (
    [fcoltype] NVARCHAR(2),
    [fcoltypeo] NVARCHAR(3),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [pct] INT,
    [comment] NVARCHAR(MAX),
    [emptyval] NVARCHAR(1),
    [vvemptysw] NVARCHAR(1),
    [uniqval] NVARCHAR(1),
    [vvreq] NVARCHAR(1),
    [inuk] NVARCHAR(1),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gcrul')
BEGIN

CREATE TABLE [gcrul] (
    [sqlnum] INT,
    [gcrul80] NVARCHAR(80),
    [gcrulabsgn] NVARCHAR(1),
    [hitcnt] INT,
    [hitsql] NVARCHAR(MAX),
    [excepcnt] INT,
    [gcrulsql] NVARCHAR(MAX),
    [colnam] NVARCHAR(10)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxdecl')
BEGIN

CREATE TABLE [lxdecl] (
    [lxdecl] NVARCHAR(1),
    [lxdeclnam] NVARCHAR(40),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pplemmau')
BEGIN

CREATE TABLE [pplemmau] (
    [pplemma] NVARCHAR(26),
    [pplemmau] NVARCHAR(42)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqlrun')
BEGIN

CREATE TABLE [sqlrun] (
    [sqlnum] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxsqlobs')
BEGIN

CREATE TABLE [syntxsqlobs] (
    [sqlnum] INT,
    [into] NVARCHAR(50),
    [wholesql] NVARCHAR(MAX),
    [comment] NVARCHAR(MAX),
    [fieldlist] NVARCHAR(80),
    [longparm] NVARCHAR(MAX),
    [obs] INT,
    [exrecnum1] NVARCHAR(8),
    [callset] NVARCHAR(8),
    [from] NVARCHAR(120),
    [where] NVARCHAR(140),
    [group] NVARCHAR(254),
    [having] NVARCHAR(110),
    [union] NVARCHAR(25),
    [tempinto] NVARCHAR(25),
    [rule] NVARCHAR(60),
    [fields] NVARCHAR(80),
    [hitsql] NVARCHAR(MAX),
    [hitsqlgrp] NVARCHAR(MAX),
    [overnum] INT,
    [exrecnum2] NVARCHAR(8),
    [onesenskip] INT,
    [reqexrul] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'consttypp')
BEGIN

CREATE TABLE [consttypp] (
    [consttyp] INT,
    [consttypp] INT,
    [constp] INT,
    [optreq] NVARCHAR(1),
    [partdescr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxprefixm2')
BEGIN

CREATE TABLE [lxprefixm2] (
    [lxprefix] NVARCHAR(12),
    [slxprefix] NVARCHAR(12),
    [lxprefixm2] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'complementary')
BEGIN

CREATE TABLE [complementary] (
    [hcadjunct] INT,
    [gntnum] INT,
    [complemtyp] NVARCHAR(1),
    [prk1compl] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'progreg')
BEGIN

CREATE TABLE [progreg] (
    [progreg] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btype2')
BEGIN

CREATE TABLE [btype2] (
    [btype2] NVARCHAR(4),
    [btype] NVARCHAR(2),
    [backdomain] NVARCHAR(1),
    [backexcep] NVARCHAR(1),
    [back] NVARCHAR(10),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ihfuncpair')
BEGIN

CREATE TABLE [ihfuncpair] (
    [ihfunc] NVARCHAR(1),
    [ihfunc2] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT,
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mdecl')
BEGIN

CREATE TABLE [mdecl] (
    [mdecl] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul0d')
BEGIN

CREATE TABLE [accrul0d] (
    [accrul0d] INT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [inflcnt] BIGINT,
    [inflpct] INT,
    [gntcnt] BIGINT,
    [gntpct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exunaphits')
BEGIN

CREATE TABLE [exunaphits] (
    [sqlnum] INT,
    [recnum] INT,
    [excod] NVARCHAR(1)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sigthem3')
BEGIN

CREATE TABLE [sigthem3] (
    [sigthem3] NVARCHAR(1),
    [sigmatic3] NVARCHAR(1),
    [thematic3] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [cnt] BIGINT,
    [roword] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sroot')
BEGIN

CREATE TABLE [sroot] (
    [root] NVARCHAR(22),
    [rsrootnum] NVARCHAR(1),
    [srootnum] INT,
    [srootcmpl] NVARCHAR(1),
    [_nullflags] NVARCHAR(MAX)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramcord_change_pre')
BEGIN

CREATE TABLE [gramcord_change_pre] (
    [verse] NVARCHAR(7),
    [recnum] INT,
    [chfield] NVARCHAR(30),
    [subfield] NVARCHAR(9),
    [oldval] NVARCHAR(10),
    [new] NVARCHAR(10),
    [chjustif] NVARCHAR(MAX),
    [lemprofil] NVARCHAR(23),
    [olemprofil] NVARCHAR(23)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpol')
BEGIN

CREATE TABLE [codpol] (
    [hcodpolnum] INT,
    [codpolnum] INT,
    [cord] NVARCHAR(9),
    [lev] INT,
    [poldescr] NVARCHAR(100),
    [cordlet] NVARCHAR(1),
    [cordnum] INT,
    [comment] NVARCHAR(MAX),
    [validate] NVARCHAR(1),
    [descrmemo] NVARCHAR(MAX),
    [codpolcmpl] BIT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msvstemtyp')
BEGIN

CREATE TABLE [msvstemtyp] (
    [msvstemtyp] NVARCHAR(1),
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [cnt] BIGINT,
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul2')
BEGIN

CREATE TABLE [accrul2] (
    [accsect] INT,
    [accrul2] INT,
    [accrul2ord] INT,
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [acc2sql] NVARCHAR(MAX),
    [ipacctyp] NVARCHAR(1),
    [gravacut] NVARCHAR(1),
    [comment] NVARCHAR(MAX),
    [aftb4] NVARCHAR(1),
    [pct] INT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrull')
BEGIN

CREATE TABLE [accrull] (
    [accrul2] INT,
    [accrull] INT,
    [iacctypdub] NVARCHAR(2),
    [accent3] NVARCHAR(1),
    [cacctypc] NVARCHAR(1),
    [cnt] BIGINT
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stat')
BEGIN

CREATE TABLE [stat] (
    [stat] NVARCHAR(5)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'punct')
BEGIN

CREATE TABLE [punct] (
    [punct] NVARCHAR(3),
    [descr] NVARCHAR(80)
);
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asmtyppos')
BEGIN

CREATE TABLE [asmtyppos] (
    [asmpos] INT,
    [asmtyppos] NVARCHAR(1),
    [asmtyp] NVARCHAR(1),
    [cnt] BIGINT,
    [descr] NVARCHAR(80),
    [comment] NVARCHAR(MAX),
    [roword] INT,
    [pct] INT
);
END
GO


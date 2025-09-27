-- SQL Server table creation script generated from DBF files
SET NOCOUNT ON;
GO

-- Creating table for IPACCTYPDU.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ipacctypdu')
BEGIN
    CREATE TABLE [ipacctypdu] (
     [IPACCTYPDU] NVARCHAR(2),
 [IPACCTYP] NVARCHAR(1),
 [IPACCTYP2] NVARCHAR(1),
 [CNT] BIGINT,
 [INFLCNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for prg.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prg')
BEGIN
    CREATE TABLE [prg] (
     [PRG] NVARCHAR(20),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRGTYP] NVARCHAR(1)
    );
END
GO


-- Creating table for ACCCLASS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accclass')
BEGIN
    CREATE TABLE [accclass] (
     [ACCCSECT] INT,
 [ACCCAT] INT,
 [ACCRUL] INT,
 [ACCCLASS] INT,
 [DESCR] NVARCHAR(80),
 [RECESDFLT] NVARCHAR(1),
 [ACCCLASSQL] NVARCHAR(MAX),
 [ACCSQLMIN] NVARCHAR(MAX),
 [D1ORD] INT,
 [CACCTYPR] NVARCHAR(1),
 [NOBUILD] BIT,
 [INFLCNT] BIGINT,
 [GNTCNT] BIGINT,
 [INFLPCT] DECIMAL(4,1),
 [GNTPCT] DECIMAL(4,1),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for latclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'latclass')
BEGIN
    CREATE TABLE [latclass] (
     [LATCLASS] NVARCHAR(1),
 [LATINNAME] NVARCHAR(20),
 [NOMCLASS] NVARCHAR(1),
 [DECLD] NVARCHAR(1),
 [CJUGV] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for case.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'case')
BEGIN
    CREATE TABLE [case] (
     [CASE] NVARCHAR(1),
 [CASENAME] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for byteval.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'byteval')
BEGIN
    CREATE TABLE [byteval] (
     [COLNAM] NVARCHAR(30),
 [ATTRNAM] NVARCHAR(25),
 [BYTEPOS] INT,
 [ATTRCODE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for adjtyp2_predpos2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp2_predpos2')
BEGIN
    CREATE TABLE [adjtyp2_predpos2] (
     [ADJTYP2] NVARCHAR(1),
 [PREDPOS2] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for replicen.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'replicen')
BEGIN
    CREATE TABLE [replicen] (
     [REPLICEN] NVARCHAR(6),
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for disctyp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'disctyp2')
BEGIN
    CREATE TABLE [disctyp2] (
     [DISCTYP] NVARCHAR(1),
 [DISCTYP2] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for KAIREP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kairep')
BEGIN
    CREATE TABLE [kairep] (
     [KAIREP] NVARCHAR(5),
 [CNT] BIGINT,
 [REPORTCNT] BIGINT,
 [ACFPAIR] NVARCHAR(2),
 [ACFPAIR2] NVARCHAR(2),
 [ROWORD3] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ppmlexeme.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppmlexeme')
BEGIN
    CREATE TABLE [ppmlexeme] (
     [MSLEMMA] NVARCHAR(26),
 [PPMLEMMA] NVARCHAR(26),
 [PPART] NVARCHAR(1),
 [MLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [PPMSLEMMA] NVARCHAR(26),
 [UK1MLEX] INT,
 [UK1PPSMPL] INT,
 [UK1PPSUB] INT,
 [UK1PI] INT,
 [UK1LEXV] INT
    );
END
GO


-- Creating table for justtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'justtyp')
BEGIN
    CREATE TABLE [justtyp] (
     [JUSTTYP] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CODPOLNUM] INT
    );
END
GO


-- Creating table for scrctrlkeys.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrctrlkeys')
BEGIN
    CREATE TABLE [scrctrlkeys] (
     [COMMENT] NVARCHAR(MAX),
 [CNSTMENUNU] INT
    );
END
GO


-- Creating table for btypesubdecl3g.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btypesubdecl3g')
BEGIN
    CREATE TABLE [btypesubdecl3g] (
     [BTYPE] NVARCHAR(2),
 [SUBDECL3G] NVARCHAR(2),
 [CLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1BTYPDCL] INT
    );
END
GO


-- Creating table for COLNAMPAIR.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colnampair')
BEGIN
    CREATE TABLE [colnampair] (
     [CCOLNAM] NVARCHAR(10),
 [PCOLNAM] NVARCHAR(10),
 [CRELRANK] INT
    );
END
GO


-- Creating table for POLICY.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'policy')
BEGIN
    CREATE TABLE [policy] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1POL] INT
    );
END
GO


-- Creating table for pnsjust.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pnsjust')
BEGIN
    CREATE TABLE [pnsjust] (
     [PNSJUST] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PNSSUBJ] NVARCHAR(1),
 [ARTSUBJ] NVARCHAR(1),
 [ARTPNS] NVARCHAR(1),
 [PNSPRON] NVARCHAR(1),
 [SUBJPRON] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for REFNAM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refnam')
BEGIN
    CREATE TABLE [refnam] (
     [MIN_VERSE] NVARCHAR(7),
 [LEMMA] NVARCHAR(26),
 [REFID] INT,
 [CNT] BIGINT,
 [PPT] NVARCHAR(1),
 [GREEKORD] NVARCHAR(23),
 [UPPER] NVARCHAR(1),
 [LINSTCNT] NVARCHAR(1),
 [HINSTCNT] NVARCHAR(1),
 [HOMONYM] NVARCHAR(1),
 [SYNONYMCOD] NVARCHAR(1),
 [LEMID] INT,
 [DSRC] NVARCHAR(26),
 [DPTR] INT,
 [DPTR2] INT,
 [DREL] NVARCHAR(5),
 [DPHRASE] NVARCHAR(50),
 [COMMENT] NVARCHAR(MAX),
 [DISCIPL_BR] NVARCHAR(1),
 [LEXART] NVARCHAR(4),
 [UK1LEX] INT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for msvstemtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msvstemtyp')
BEGIN
    CREATE TABLE [msvstemtyp] (
     [MSVSTEMTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for SUBORDMOODEXCEP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subordmoodexcep')
BEGIN
    CREATE TABLE [subordmoodexcep] (
     [EXCNT] INT,
 [TOTCODED] INT,
 [PCTRULE] DECIMAL,
 [LEMMA] NVARCHAR(26),
 [MOOD] NVARCHAR(1),
 [GNTNUM] INT,
 [SUBGNTNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for asmtyppos.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asmtyppos')
BEGIN
    CREATE TABLE [asmtyppos] (
     [ASMPOS] INT,
 [ASMTYPPOS] NVARCHAR(1),
 [ASMTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [PCT] INT
    );
END
GO


-- Creating table for eljust.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eljust')
BEGIN
    CREATE TABLE [eljust] (
     [ELJUST] NVARCHAR(5),
 [DESCRIP] NVARCHAR(120),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for BTYPELDECL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btypeldecl')
BEGIN
    CREATE TABLE [btypeldecl] (
     [BTYPE] NVARCHAR(2),
 [ELDECL] NVARCHAR(2),
 [CLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1BTYPEL] INT
    );
END
GO


-- Creating table for fcoltype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcoltype')
BEGIN
    CREATE TABLE [fcoltype] (
     [FCOLTYPE] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for organiz.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organiz')
BEGIN
    CREATE TABLE [organiz] (
     [TOPICNUM] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for viewunion.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'viewunion')
BEGIN
    CREATE TABLE [viewunion] (
     [VIEWUNION] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX),
 [COMMENT2] NVARCHAR(MAX)
    );
END
GO


-- Creating table for INHERITCOL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol')
BEGIN
    CREATE TABLE [inheritcol] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [FKEY1COL] INT,
 [PCOLNAM] NVARCHAR(10),
 [FCOLNUM] INT,
 [PRK1INHER] INT,
 [FORK] INT,
 [INHERTYP] NVARCHAR(1)
    );
END
GO


-- Creating table for m4class.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'm4class')
BEGIN
    CREATE TABLE [m4class] (
     [M4CLASS] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [PARSED] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for semfuncc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'semfuncc')
BEGIN
    CREATE TABLE [semfuncc] (
     [SEMFUNC] NVARCHAR(5),
 [CLASS] NVARCHAR(1),
 [LXCAT] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for iscompon.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iscompon')
BEGIN
    CREATE TABLE [iscompon] (
     [IS] INT,
 [ISCOMPON] INT,
 [HCGNTNUM] INT,
 [HDDEPCOMP] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for dnfuncr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dnfuncr')
BEGIN
    CREATE TABLE [dnfuncr] (
     [DNFUNCR] NVARCHAR(1),
 [DNFUNCNAM] NVARCHAR(14),
 [FUNCTYP] NVARCHAR(1),
 [FUNCSYSTEM] NVARCHAR(1),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for gramcord_chang.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramcord_chang')
BEGIN
    CREATE TABLE [gramcord_chang] (
     [GNTNUM] INT,
 [GCCHANG] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [ERRORORIG] NVARCHAR(1),
 [PRK1GCCH] INT
    );
END
GO


-- Creating table for comparsup.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'comparsup')
BEGIN
    CREATE TABLE [comparsup] (
     [COMPARSUP] NVARCHAR(26),
 [POSITIVE] NVARCHAR(26)
    );
END
GO


-- Creating table for COLTYPE2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltype2')
BEGIN
    CREATE TABLE [coltype2] (
     [COLTYPE2] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COLTYP] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for ppstemtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppstemtyp')
BEGIN
    CREATE TABLE [ppstemtyp] (
     [PPSTEMTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for UTF8.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8')
BEGIN
    CREATE TABLE [utf8] (
     [CD1] INT,
 [CD2] INT,
 [CD3] INT,
 [LETTERNAM] NVARCHAR(80),
 [UNICODE] NVARCHAR(4),
 [GCLET] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [ACCENT] NVARCHAR(1),
 [DIERESIS] NVARCHAR(1),
 [FINAL] NVARCHAR(1),
 [UNUSED] NVARCHAR(1),
 [BREATHER] NVARCHAR(1),
 [IOTASUB] NVARCHAR(1),
 [TONIC] NVARCHAR(1),
 [UTF8] NVARCHAR(3),
 [CR1] NVARCHAR(1),
 [CR2] NVARCHAR(1),
 [CR3] NVARCHAR(1),
 [HX1] NVARCHAR(1),
 [HX2] NVARCHAR(1),
 [HX3] NVARCHAR(1),
 [HX4] NVARCHAR(1),
 [HX5] NVARCHAR(1),
 [HX6] NVARCHAR(1)
    );
END
GO


-- Creating table for PROJPRGS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'projprgs')
BEGIN
    CREATE TABLE [projprgs] (
     [PROJNUM] INT,
 [PRGNUM] INT,
 [PROGNAME] NVARCHAR(80),
 [PRGDATE] DATE,
 [COMMENT] NVARCHAR(MAX),
 [PROJPRG] NVARCHAR(MAX),
 [PRK1PROJ] INT
    );
END
GO


-- Creating table for fpairr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fpairr')
BEGIN
    CREATE TABLE [fpairr] (
     [FPAIRR] NVARCHAR(2),
 [UPFUNC] NVARCHAR(1),
 [DNFUNCR] NVARCHAR(1),
 [RDESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for TOCPRGS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocprgs')
BEGIN
    CREATE TABLE [tocprgs] (
     [DESCR] NVARCHAR(80),
 [TOCPRG] NVARCHAR(MAX),
 [TOCDIM1] NVARCHAR(5),
 [TOCDIM2] NVARCHAR(5),
 [COMMENT] NVARCHAR(MAX),
 [PRK1TOCP] INT
    );
END
GO


-- Creating table for mlxdecl_ptcdomain.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl_ptcdomain')
BEGIN
    CREATE TABLE [mlxdecl_ptcdomain] (
     [MLXDECL] NVARCHAR(2),
 [SUBDECL3G] NVARCHAR(2),
 [PTCDOMAIN] NVARCHAR(3),
 [MLXDECLPTC] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [DECLLIST] NVARCHAR(40),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for lxstructyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxstructyp')
BEGIN
    CREATE TABLE [lxstructyp] (
     [LXSTRUCTYP] NVARCHAR(5),
 [LXCAT] NVARCHAR(1),
 [ACDFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [DHCFUNC] NVARCHAR(1),
 [NHCFUNC] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [DUSC] NVARCHAR(2),
 [HCUSC] NVARCHAR(3),
 [ACFPAIR] NVARCHAR(2),
 [FPAIR] NVARCHAR(2),
 [HCFUNCSET] NVARCHAR(2),
 [LXACFPAIR] NVARCHAR(3),
 [CNT] BIGINT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for accruled.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accruled')
BEGIN
    CREATE TABLE [accruled] (
     [ACCRUL0D] INT,
 [ACCRULED] INT,
 [DESCR] NVARCHAR(80),
 [DDCACCTYP3] INT,
 [GNTCNT] BIGINT,
 [INFLCNT] BIGINT,
 [GNTPCT] INT,
 [INFLPCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for lemrepsem.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemrepsem')
BEGIN
    CREATE TABLE [lemrepsem] (
     [LRSTYP] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [UK1LRS] INT,
 [CNT] BIGINT,
 [UK1REPSEM] INT
    );
END
GO


-- Creating table for FKEY.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkey')
BEGIN
    CREATE TABLE [fkey] (
     [PFILNAM] NVARCHAR(20),
 [UKNUM] INT,
 [PCOLNAM] NVARCHAR(10),
 [CFILNAM] NVARCHAR(20),
 [FKEYNUM] INT,
 [FKEYCOL] NVARCHAR(10),
 [COMPORD] INT,
 [FKWHERE] NVARCHAR(140),
 [SQLNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [PARING] NVARCHAR(1),
 [FKEYCOMPLX] NVARCHAR(MAX),
 [SUBWHERE] NVARCHAR(75),
 [EMPTWHERE] NVARCHAR(100),
 [UK1CFILFK] INT,
 [UK1UKCOLN] INT,
 [UK1UK] INT,
 [PRK1FKEY] INT
    );
END
GO


-- Creating table for carap.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'carap')
BEGIN
    CREATE TABLE [carap] (
     [GNTNUM] INT,
 [ACCHAIN] INT,
 [IACCTYPDUO] NVARCHAR(2),
 [CARAPTYP3] NVARCHAR(1),
 [CARAPTYP7] NVARCHAR(1),
 [ENCLINKTYP] INT,
 [ACCRUL2] INT
    );
END
GO


-- Creating table for eic.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eic')
BEGIN
    CREATE TABLE [eic] (
     [REPORT_A] NVARCHAR(5),
 [CLAUSTYP] NVARCHAR(5),
 [REPORT_B] NVARCHAR(5),
 [ART] NVARCHAR(1)
    );
END
GO


-- Creating table for coltopic.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltopic')
BEGIN
    CREATE TABLE [coltopic] (
     [COLTOPIC1] NVARCHAR(1),
 [COLTOPIC] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [FCNUM] INT
    );
END
GO


-- Creating table for modruloutlin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modruloutlin')
BEGIN
    CREATE TABLE [modruloutlin] (
     [HMODROWNUM] INT,
 [MODROWNUM] INT,
 [MRORD] NVARCHAR(9),
 [LEV] INT,
 [MODRULDESC] NVARCHAR(100),
 [MRORDLET] NVARCHAR(1),
 [MRORDNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [RULNUM] INT,
 [MODRUL] INT,
 [MODRULMOD] INT,
 [MODROWTYP] NVARCHAR(1),
 [SQLNUM] INT,
 [SAMPLSIZ] INT,
 [EXCCNT] INT
    );
END
GO


-- Creating table for const.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'const')
BEGIN
    CREATE TABLE [const] (
     [CONST] INT,
 [DESC1] NVARCHAR(80),
 [DESCR] NVARCHAR(80),
 [COLNAM] NVARCHAR(10),
 [CONSTTYP] INT
    );
END
GO


-- Creating table for organizhier.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organizhier')
BEGIN
    CREATE TABLE [organizhier] (
     [TOPICNUM] INT,
 [DTOPICNUM] INT,
 [TOPORD] NVARCHAR(1),
 [PRK1ORGNZH] INT
    );
END
GO


-- Creating table for SUBORDMOOD.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subordmood')
BEGIN
    CREATE TABLE [subordmood] (
     [SBLEMMA] NVARCHAR(26),
 [UK1LEX] INT,
 [EXCNT] INT,
 [CNT] BIGINT,
 [TOTCODED] INT,
 [PCTRULE] DECIMAL,
 [MOOD] NVARCHAR(1)
    );
END
GO


-- Creating table for SYNTXARTICLES.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxarticles')
BEGIN
    CREATE TABLE [syntxarticles] (
     [ARTICLE] NVARCHAR(MAX),
 [TITLE] NVARCHAR(150),
 [PRK1STXA] INT
    );
END
GO


-- Creating table for asform.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asform')
BEGIN
    CREATE TABLE [asform] (
     [IWORD] NVARCHAR(23),
 [LEMPROFIL] NVARCHAR(23),
 [LEXART] NVARCHAR(2),
 [DECL] NVARCHAR(1),
 [PPART] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [DECLHDWD] NVARCHAR(20),
 [PARSHDWD] NVARCHAR(23),
 [LXPREFIX] NVARCHAR(12),
 [LXPROTO] NVARCHAR(20),
 [LXSUFFIX] NVARCHAR(4),
 [CJUG] NVARCHAR(1),
 [DPROTO] NVARCHAR(20),
 [ORIGSPEL] NVARCHAR(20),
 [PREFIX] NVARCHAR(16),
 [TRUNK] NVARCHAR(24),
 [BACK] NVARCHAR(10),
 [TERMIN] NVARCHAR(12),
 [POSTCOMP] NVARCHAR(8),
 [PTRUNK] NVARCHAR(22),
 [PPARTHDWD] NVARCHAR(20),
 [DECLPROFIL] NVARCHAR(6),
 [UPPER] NVARCHAR(1),
 [FOREIGN] NVARCHAR(1),
 [CACCTYP] NVARCHAR(1),
 [WLEN] INT,
 [INFLC] NVARCHAR(34),
 [IWORD2] NVARCHAR(23),
 [ELDECL] NVARCHAR(2),
 [SUBDECL] NVARCHAR(1),
 [JSUBST] NVARCHAR(1),
 [BTYPE] NVARCHAR(2),
 [BGEND] NVARCHAR(1),
 [SECJUG] NVARCHAR(1),
 [SECPTRUNK] NVARCHAR(1),
 [IACCU] NVARCHAR(3),
 [TERMEXCEP] NVARCHAR(1),
 [CLASS] NVARCHAR(1)
    );
END
GO


-- Creating table for tens.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tens')
BEGIN
    CREATE TABLE [tens] (
     [TENS] NVARCHAR(1),
 [INDICDESCR] NVARCHAR(20),
 [INDICDESC2] NVARCHAR(80),
 [FINNONIND] NVARCHAR(12),
 [INFINITE] NVARCHAR(12),
 [ASPECT] NVARCHAR(1),
 [PRIMHIST] NVARCHAR(10),
 [TENSMOODS] NVARCHAR(6),
 [AUG] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for mslemmau.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mslemmau')
BEGIN
    CREATE TABLE [mslemmau] (
     [MSLEMMA] NVARCHAR(26),
 [MSART] NVARCHAR(2),
 [MSARTU] NVARCHAR(5),
 [MSLEMMAU] NVARCHAR(42)
    );
END
GO


-- Creating table for DEPHDPAIRS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dephdpairs')
BEGIN
    CREATE TABLE [dephdpairs] (
     [PAIRNUM] INT,
 [DEPWDNUM] INT,
 [HDWDNUM] INT,
 [PRK1DEPHD] INT
    );
END
GO


-- Creating table for ancpair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ancpair')
BEGIN
    CREATE TABLE [ancpair] (
     [DESFILNAM] NVARCHAR(20),
 [ANCFILNAM] NVARCHAR(20),
 [UK1ANC] INT
    );
END
GO


-- Creating table for INTIMLEV.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'intimlev')
BEGIN
    CREATE TABLE [intimlev] (
     [INTIMLEV] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [AC] NVARCHAR(1),
 [CORELEV] NVARCHAR(5),
 [FUNCSYSTEM] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for DDCACCTYP3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ddcacctyp3')
BEGIN
    CREATE TABLE [ddcacctyp3] (
     [CACCTYP3] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [DDCACCTYP3] INT,
 [CNT] BIGINT,
 [ACCRUL0] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for redundold.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'redundold')
BEGIN
    CREATE TABLE [redundold] (
     [SKIP] NVARCHAR(1),
 [PFILNAM] NVARCHAR(20),
 [UKNUM] INT,
 [CFILNAM] NVARCHAR(20),
 [INST] INT,
 [COLNAM] NVARCHAR(10),
 [COMPORD] INT,
 [PCOLNAM] NVARCHAR(10),
 [CCOLNAM] NVARCHAR(10),
 [MKCOLCNT] BIGINT,
 [STR] NVARCHAR(150),
 [REDUNSQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD3] INT,
 [ERRCNT] INT,
 [HITCNT] INT
    );
END
GO


-- Creating table for SYNTXREQ.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxreq')
BEGIN
    CREATE TABLE [syntxreq] (
     [OVERNUM] INT,
 [CONDITION] NVARCHAR(65),
 [REQ] NVARCHAR(80),
 [ORD1] INT,
 [ORD2] INT,
 [ORD3] INT,
 [SQLNUM] INT,
 [PRK1SNTXR] INT
    );
END
GO


-- Creating table for UTF8INDX.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8indx')
BEGIN
    CREATE TABLE [utf8indx] (
     [FILNAM] NVARCHAR(20),
 [COL1] NVARCHAR(120),
 [COL2] NVARCHAR(30),
 [UTF8FILNAM] NVARCHAR(20),
 [PATH] NVARCHAR(100)
    );
END
GO


-- Creating table for ppvstem.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppvstem')
BEGIN
    CREATE TABLE [ppvstem] (
     [PPVSTEM] NVARCHAR(22),
 [ROOT] NVARCHAR(22)
    );
END
GO


-- Creating table for coltyp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltyp2')
BEGIN
    CREATE TABLE [coltyp2] (
     [COLTYP2] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COLTYP] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for srcclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srcclass')
BEGIN
    CREATE TABLE [srcclass] (
     [SRCCLASS] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for PROJECTS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'projects')
BEGIN
    CREATE TABLE [projects] (
     [PROJNUM] INT,
 [PROJECT] NVARCHAR(80),
 [ENTRYDATE] DATE,
 [COMMENT] NVARCHAR(MAX),
 [PROJGOALS] NVARCHAR(MAX)
    );
END
GO


-- Creating table for TOCPAIR.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocpair')
BEGIN
    CREATE TABLE [tocpair] (
     [ORDER2A] INT,
 [ORDER2] INT,
 [INDENTA] INT,
 [INDENTB] INT,
 [PRK1TOCPR] INT
    );
END
GO


-- Creating table for fkeyerr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkeyerr')
BEGIN
    CREATE TABLE [fkeyerr] (
     [FKTEMPID] INT,
 [CFILNAM] NVARCHAR(20),
 [FKEYNUM] INT,
 [PARING] INT,
 [CNT] BIGINT,
 [FKSQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for coltype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'coltype')
BEGIN
    CREATE TABLE [coltype] (
     [COLTYPE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COLTYP] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for GNTROWSOURCE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntrowsource')
BEGIN
    CREATE TABLE [gntrowsource] (
     [COLNAM] NVARCHAR(10),
 [ROWSOURCEO] NVARCHAR(1),
 [ROWSOURCE] NVARCHAR(1),
 [ANCFILNAM] NVARCHAR(20),
 [SOURCKEY] INT
    );
END
GO


-- Creating table for cnstpart5.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpart5')
BEGIN
    CREATE TABLE [cnstpart5] (
     [CNSTNUM] INT,
 [CNSTGRP] INT,
 [CNSTPART] NVARCHAR(1),
 [GNTNUM] INT,
 [UK1CNSTP] INT,
 [PRK1CNST5] INT
    );
END
GO


-- Creating table for CODES.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codes')
BEGIN
    CREATE TABLE [codes] (
     [COLNAM] NVARCHAR(10),
 [CODE] NVARCHAR(1),
 [DESCR100] NVARCHAR(100),
 [COMMENT] NVARCHAR(MAX),
 [VALORD] INT,
 [CNTINCOL] BIGINT,
 [PCTINCOL] INT,
 [PRK1CODES] INT
    );
END
GO


-- Creating table for TVPPART.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tvppart')
BEGIN
    CREATE TABLE [tvppart] (
     [TV] NVARCHAR(2),
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [PPART] NVARCHAR(1),
 [IPARADIGM] NVARCHAR(26),
 [PTCDOMAIN] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [AUG] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for VERSE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verse')
BEGIN
    CREATE TABLE [verse] (
     [BKCHAP] NVARCHAR(4),
 [VERSE] NVARCHAR(7)
    );
END
GO


-- Creating table for vvempty.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvempty')
BEGIN
    CREATE TABLE [vvempty] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [EWHERE] NVARCHAR(150),
 [SCOPE] NVARCHAR(150),
 [COMMENT] NVARCHAR(MAX),
 [SCOPESQL] NVARCHAR(MAX),
 [CONDET] NVARCHAR(1),
 [EWHERRCNT] INT,
 [SCOPERRCNT] INT,
 [FCOLNUM] INT
    );
END
GO


-- Creating table for studies.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'studies')
BEGIN
    CREATE TABLE [studies] (
     [STUDY] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PROG] NVARCHAR(MAX),
 [STUDYNUM] INT
    );
END
GO


-- Creating table for gcvers5stru.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gcvers5stru')
BEGIN
    CREATE TABLE [gcvers5stru] (
     [COLNAM] NVARCHAR(15),
 [COLTYP] NVARCHAR(1),
 [COLWID] INT,
 [FIELD_DEC] INT,
 [RECNUM] INT
    );
END
GO


-- Creating table for memos.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'memos')
BEGIN
    CREATE TABLE [memos] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [FCOLNUM] INT,
 [MEMOFIELD] NVARCHAR(MAX),
 [UKCOL1] NVARCHAR(10),
 [MEMONUM] INT
    );
END
GO


-- Creating table for enttyp.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'enttyp')
BEGIN
    CREATE TABLE [enttyp] (
     [ENTTYPNUM] INT,
 [ENTTYPNAME] NVARCHAR(30),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for LEMPROFIL2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemprofil2')
BEGIN
    CREATE TABLE [lemprofil2] (
     [LEMMA] NVARCHAR(26),
 [LEMMA2] NVARCHAR(26),
 [EQUALT] NVARCHAR(1),
 [LXCLASS] NVARCHAR(1),
 [LXCLASS2] NVARCHAR(1)
    );
END
GO


-- Creating table for nextunit.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nextunit')
BEGIN
    CREATE TABLE [nextunit] (
     [NEXTUNIT] INT
    );
END
GO


-- Creating table for lxcjugo.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxcjugo')
BEGIN
    CREATE TABLE [lxcjugo] (
     [LXPROTO] NVARCHAR(20),
 [LXCJUG] NVARCHAR(3),
 [LXCJUGO] NVARCHAR(6),
 [TYP13LX] NVARCHAR(3),
 [C1] NVARCHAR(1),
 [C2] NVARCHAR(1),
 [C3] NVARCHAR(1),
 [C4] NVARCHAR(1),
 [C5] NVARCHAR(1),
 [C6] NVARCHAR(1)
    );
END
GO


-- Creating table for sslemmau.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sslemmau')
BEGIN
    CREATE TABLE [sslemmau] (
     [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(2),
 [SSARTU] NVARCHAR(5),
 [SSLEMMAU] NVARCHAR(42)
    );
END
GO


-- Creating table for DEPONENT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'deponent')
BEGIN
    CREATE TABLE [deponent] (
     [DEPONENT] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [VERBTYPE1] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for gcneg.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gcneg')
BEGIN
    CREATE TABLE [gcneg] (
     [GNTNUM] INT,
 [CNSTNUMM] INT,
 [PRIMNEG] BIT,
 [PRK1GCNEG] INT
    );
END
GO


-- Creating table for vvcoltype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvcoltype')
BEGIN
    CREATE TABLE [vvcoltype] (
     [VVTYPE] NVARCHAR(1),
 [COLTYPE] NVARCHAR(3),
 [VVCOLTYPE] NVARCHAR(4),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for lemrepsem2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemrepsem2')
BEGIN
    CREATE TABLE [lemrepsem2] (
     [LEMMA] NVARCHAR(26),
 [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [CNT] BIGINT,
 [UK1LRS2] INT
    );
END
GO


-- Creating table for gcrul.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gcrul')
BEGIN
    CREATE TABLE [gcrul] (
     [SQLNUM] INT,
 [GCRUL80] NVARCHAR(80),
 [GCRULABSGN] NVARCHAR(1),
 [HITCNT] INT,
 [HITSQL] NVARCHAR(MAX),
 [EXCEPCNT] INT,
 [GCRULSQL] NVARCHAR(MAX),
 [COLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for gntscope.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntscope')
BEGIN
    CREATE TABLE [gntscope] (
     [GNTSCOPE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [GNTSCOSQL1] NVARCHAR(MAX),
 [GNTSCOSQL2] NVARCHAR(MAX),
 [NOBUILD] BIT
    );
END
GO


-- Creating table for logosnaerr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'logosnaerr')
BEGIN
    CREATE TABLE [logosnaerr] (
     [GNTNUM] INT,
 [BKCHAPVERS] NVARCHAR(7),
 [WORD] NVARCHAR(20),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for lxclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxclass')
BEGIN
    CREATE TABLE [lxclass] (
     [LXCLASS] NVARCHAR(1),
 [LXCLASSNAM] NVARCHAR(30),
 [LXCAT] NVARCHAR(1),
 [GRAMCLAS] NVARCHAR(1),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [LXCLASTRUC] NVARCHAR(7),
 [LXCLASPRNM] NVARCHAR(28)
    );
END
GO


-- Creating table for syntxsqloutlin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxsqloutlin')
BEGIN
    CREATE TABLE [syntxsqloutlin] (
     [FCDESCR] NVARCHAR(123),
 [FCNUM] INT,
 [HFCNUM] INT,
 [ORDFACTOR] NVARCHAR(9),
 [LEV] INT,
 [RELORD] INT,
 [SQLNUM] INT
    );
END
GO


-- Creating table for modrulmod.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modrulmod')
BEGIN
    CREATE TABLE [modrulmod] (
     [MODRULMOD] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [MODPRG] NVARCHAR(20)
    );
END
GO


-- Creating table for iacctyps.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctyps')
BEGIN
    CREATE TABLE [iacctyps] (
     [IACCTYPS] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for punctstr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'punctstr')
BEGIN
    CREATE TABLE [punctstr] (
     [PUNCTSTR] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [PMARK] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for SUBDECL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl')
BEGIN
    CREATE TABLE [subdecl] (
     [DECL] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [GENDS] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [CLASSES] NVARCHAR(8),
 [CLASS] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [MLEMMA] NVARCHAR(26),
 [MLEMMA2] NVARCHAR(26),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for HALFIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'halfin')
BEGIN
    CREATE TABLE [halfin] (
     [HALFIN] NVARCHAR(20),
 [COMMENT] NVARCHAR(MAX),
 [CURDATE] DATE
    );
END
GO


-- Creating table for excod.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'excod')
BEGIN
    CREATE TABLE [excod] (
     [EXCOD] NVARCHAR(1),
 [EXCODNAM] NVARCHAR(50)
    );
END
GO


-- Creating table for hfuncpol.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hfuncpol')
BEGIN
    CREATE TABLE [hfuncpol] (
     [HFUNCPOL] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [WHOLESQL] NVARCHAR(MAX),
 [CONVORD] NVARCHAR(1),
 [HFUNCSET] INT
    );
END
GO


-- Creating table for btermindet.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btermindet')
BEGIN
    CREATE TABLE [btermindet] (
     [BTERMINDET] NVARCHAR(8),
 [SUBDECL] NVARCHAR(2),
 [BTYPE] NVARCHAR(2),
 [NUMB] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [BACKEXCEP] NVARCHAR(1),
 [TERMEXCEP] NVARCHAR(1),
 [TERMIN] NVARCHAR(12),
 [BACK] NVARCHAR(10),
 [UK1SUBDT] INT,
 [BTYPE2] NVARCHAR(4),
 [ROWORD3] INT
    );
END
GO


-- Creating table for ancpivot.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ancpivot')
BEGIN
    CREATE TABLE [ancpivot] (
     [FILNAM] NVARCHAR(20),
 [ROWORD] INT
    );
END
GO


-- Creating table for kaigrp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kaigrp')
BEGIN
    CREATE TABLE [kaigrp] (
     [KAIGRP] INT,
 [KAIREP] NVARCHAR(5),
 [HDPTR] INT,
 [HDPTR2] INT,
 [CNT] BIGINT,
 [NEGJUNCT] NVARCHAR(1),
 [KAIGRPTYP] NVARCHAR(1),
 [DISTL] BIT,
 [UK1PKG] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for vvrlabltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvrlabltyp')
BEGIN
    CREATE TABLE [vvrlabltyp] (
     [VVRLABLTP1] NVARCHAR(1),
 [VVRLABLTYP] NVARCHAR(1),
 [DESCRIP] NVARCHAR(120),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for negreln.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negreln')
BEGIN
    CREATE TABLE [negreln] (
     [GNTNUM] INT,
 [NEGRELTYP] NVARCHAR(1),
 [NEGHD] INT,
 [NEGRELI] NVARCHAR(1),
 [PRK1NEGRLN] INT
    );
END
GO


-- Creating table for class.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'class')
BEGIN
    CREATE TABLE [class] (
     [CLASS] NVARCHAR(1),
 [CLASSNAME] NVARCHAR(30),
 [LXCLASS] NVARCHAR(1),
 [MOODS] NVARCHAR(50),
 [LATCLASS] NVARCHAR(1),
 [THRAXCLASS] NVARCHAR(1),
 [PERSP] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [CLASSHFUNC] NVARCHAR(1),
 [CLASSDFUNC] NVARCHAR(1),
 [ATTRSCALE] INT,
 [FGCLASS] NVARCHAR(1),
 [CLASSTRUC] NVARCHAR(6),
 [CLASPHRNAM] NVARCHAR(28),
 [PARSTYP] NVARCHAR(1)
    );
END
GO


-- Creating table for mslxdecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mslxdecl')
BEGIN
    CREATE TABLE [mslxdecl] (
     [MSLXDECL] NVARCHAR(2),
 [MDECL] NVARCHAR(1),
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for adjtyp2.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp2')
BEGIN
    CREATE TABLE [adjtyp2] (
     [ADJTYP2] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ACFPAIR] NVARCHAR(2),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for CALLSET.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'callset')
BEGIN
    CREATE TABLE [callset] (
     [CALLSET] NVARCHAR(8),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for NT2STWORD.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nt2stword')
BEGIN
    CREATE TABLE [nt2stword] (
     [NTWORD] NVARCHAR(26),
 [PARS7] NVARCHAR(7),
 [LEMMA] NVARCHAR(26),
 [MSTWORD] NVARCHAR(26),
 [LSTWORD] NVARCHAR(26),
 [NSTREAS] NVARCHAR(1),
 [UK1NT2ST] INT
    );
END
GO


-- Creating table for disc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'disc')
BEGIN
    CREATE TABLE [disc] (
     [DISCEXPRES] INT,
 [DISCSTRUHD] INT,
 [GNTNUM] INT,
 [DISCLEV] BIGINT,
 [DISCNUM] INT
    );
END
GO


-- Creating table for INFCTRL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infctrl')
BEGIN
    CREATE TABLE [infctrl] (
     [LEMMA] NVARCHAR(26),
 [REPORT] NVARCHAR(5)
    );
END
GO


-- Creating table for pparthdwd_orig.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pparthdwd_orig')
BEGIN
    CREATE TABLE [pparthdwd_orig] (
     [LEMPROFILO] NVARCHAR(23),
 [LEMPROFIL] NVARCHAR(23),
 [CJUG] NVARCHAR(1),
 [PPART] NVARCHAR(1),
 [PTRUNK] NVARCHAR(22),
 [PPARTHDWD] NVARCHAR(20),
 [PPPROFIL] NVARCHAR(7),
 [CNT] BIGINT,
 [TYP1] NVARCHAR(1),
 [LXPREFIX] NVARCHAR(10),
 [LXPREFIX2] NVARCHAR(10),
 [LXPREFIX3] NVARCHAR(10),
 [RECN] INT,
 [PREP1] NVARCHAR(4)
    );
END
GO


-- Creating table for slxprefix.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'slxprefix')
BEGIN
    CREATE TABLE [slxprefix] (
     [SLXPREFIX] NVARCHAR(12),
 [PREPINIT] NVARCHAR(10),
 [SPREP] NVARCHAR(4),
 [SPREP1] NVARCHAR(4),
 [PREFTYP] NVARCHAR(1)
    );
END
GO


-- Creating table for infl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infl')
BEGIN
    CREATE TABLE [infl] (
     [MWORD] NVARCHAR(26),
 [MWORDU] NVARCHAR(42),
 [BREATHER] NVARCHAR(1),
 [BREATHPOS] INT,
 [ACCENT] NVARCHAR(1),
 [ACC1POS] INT,
 [UPPER] NVARCHAR(1),
 [DIERVOWL] NVARCHAR(1),
 [DIERPOS] INT,
 [IOTASVOWL1] NVARCHAR(1),
 [IOTASPOS1] INT,
 [IOTASVOWL2] NVARCHAR(1),
 [IOTASPOS2] INT,
 [ACC2POS] INT,
 [CRASIS] NVARCHAR(1),
 [ELISION] INT,
 [CACCTYP] NVARCHAR(1),
 [WLEN] INT,
 [SYLCNT] INT,
 [STDM] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1DIAC] INT,
 [GRCOLATE] NVARCHAR(20)
    );
END
GO


-- Creating table for aphmpos.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphmpos')
BEGIN
    CREATE TABLE [aphmpos] (
     [APHMPOS] INT,
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for TERMOUTLIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'termoutlin')
BEGIN
    CREATE TABLE [termoutlin] (
     [TERM_DEFIN] NVARCHAR(80),
 [TID] INT,
 [TID2] INT,
 [ORDFACTOR] NVARCHAR(9),
 [SYNONYM] NVARCHAR(60),
 [COMMENT] NVARCHAR(MAX),
 [PRK1TERMOL] INT
    );
END
GO


-- Creating table for btypemlxdecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btypemlxdecl')
BEGIN
    CREATE TABLE [btypemlxdecl] (
     [BTYPE] NVARCHAR(2),
 [MLXDECL] NVARCHAR(2),
 [CLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1BTYPDCL] INT
    );
END
GO


-- Creating table for ddattrib1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ddattrib1')
BEGIN
    CREATE TABLE [ddattrib1] (
     [ACCRUL1] INT,
 [ISOSYL] NVARCHAR(1),
 [DDCACCTYP3] INT
    );
END
GO


-- Creating table for PTCLEMMAU.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptclemmau')
BEGIN
    CREATE TABLE [ptclemmau] (
     [PTCLEMMA] NVARCHAR(26),
 [PTCLEMMAU] NVARCHAR(42)
    );
END
GO


-- Creating table for GRAMCORD_CHANGE_PRE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramcord_change_pre')
BEGIN
    CREATE TABLE [gramcord_change_pre] (
     [VERSE] NVARCHAR(7),
 [RECNUM] INT,
 [CHFIELD] NVARCHAR(30),
 [SUBFIELD] NVARCHAR(9),
 [OLDVAL] NVARCHAR(10),
 [NEW] NVARCHAR(10),
 [CHJUSTIF] NVARCHAR(MAX),
 [LEMPROFIL] NVARCHAR(23),
 [OLEMPROFIL] NVARCHAR(23)
    );
END
GO


-- Creating table for mctypmood.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mctypmood')
BEGIN
    CREATE TABLE [mctypmood] (
     [MCTYPMOOD] NVARCHAR(2),
 [MCLAUFTYP] NVARCHAR(1),
 [MOOD] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ihustyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ihustyp')
BEGIN
    CREATE TABLE [ihustyp] (
     [IHUSTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [IHUSTYPNAM] NVARCHAR(20),
 [CONVERSION] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PCT] INT
    );
END
GO


-- Creating table for book.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'book')
BEGIN
    CREATE TABLE [book] (
     [BKNAME] NVARCHAR(40),
 [BK] INT,
 [BOOK] NVARCHAR(40),
 [BKABBREV1] NVARCHAR(2),
 [BKABBREV2] NVARCHAR(6),
 [LEMID] INT
    );
END
GO


-- Creating table for adjtyp3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp3')
BEGIN
    CREATE TABLE [adjtyp3] (
     [ADJTYP] NVARCHAR(1),
 [JDESCR] NVARCHAR(100),
 [CNT] BIGINT,
 [ROWORD] INT,
 [PCT] INT
    );
END
GO


-- Creating table for aphmtyppos.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphmtyppos')
BEGIN
    CREATE TABLE [aphmtyppos] (
     [APHMPOS] NVARCHAR(1),
 [APHMTYPPOS] NVARCHAR(1),
 [APHMTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [PCT] INT
    );
END
GO


-- Creating table for CONSTTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'consttyp')
BEGIN
    CREATE TABLE [consttyp] (
     [CONSTTYP] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CONSTPRG] NVARCHAR(MAX),
 [COLNAM] NVARCHAR(10),
 [CNT] BIGINT
    );
END
GO


-- Creating table for XPCFPAIR.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'xpcfpair')
BEGIN
    CREATE TABLE [xpcfpair] (
     [PFILNAM] NVARCHAR(20),
 [CFILNAM] NVARCHAR(20),
 [UKNUM] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for STRUCBLOC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'strucbloc')
BEGIN
    CREATE TABLE [strucbloc] (
     [GNTNUM2] INT,
 [GNTNUM] INT,
 [SUBGNTNUM2] INT,
 [SUBGNTNUM] INT,
 [SCTRTYP] NVARCHAR(1),
 [SCTR] INT,
 [SGAPJUST1] INT,
 [PRK1SBLOC] INT
    );
END
GO


-- Creating table for gramclas.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramclas')
BEGIN
    CREATE TABLE [gramclas] (
     [GRAMCLAS] NVARCHAR(1),
 [GCLASSNAME] NVARCHAR(20),
 [TCLASS] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for rules.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rules')
BEGIN
    CREATE TABLE [rules] (
     [RULENUM] INT,
 [DESCR] NVARCHAR(80),
 [MAINATTR] NVARCHAR(30),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for mlxdecl_classgend.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl_classgend')
BEGIN
    CREATE TABLE [mlxdecl_classgend] (
     [MLXDECL] NVARCHAR(2),
 [CLASS] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [MLXDECLCG] NVARCHAR(4),
 [MLXDECLGND] NVARCHAR(3),
 [ROWORD3] INT
    );
END
GO


-- Creating table for csmpl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'csmpl')
BEGIN
    CREATE TABLE [csmpl] (
     [CSMPL] NVARCHAR(20),
 [CACC] NVARCHAR(2),
 [LXPROTO] NVARCHAR(20),
 [LXACC] NVARCHAR(2),
 [TYP13LX] NVARCHAR(3),
 [LXCJUG] NVARCHAR(3)
    );
END
GO


-- Creating table for vvtypeobs.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtypeobs')
BEGIN
    CREATE TABLE [vvtypeobs] (
     [VVTYPE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ACOLTYPE] NVARCHAR(1),
 [VVUK] NVARCHAR(1),
 [VV1TAB] NVARCHAR(1),
 [VVPARSOURC] NVARCHAR(1),
 [VVCHILD] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT,
 [WHOLESQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [ERRCNT] INT
    );
END
GO


-- Creating table for infltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infltyp')
BEGIN
    CREATE TABLE [infltyp] (
     [INFLTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [M4CLASS] NVARCHAR(1)
    );
END
GO


-- Creating table for punct.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'punct')
BEGIN
    CREATE TABLE [punct] (
     [PUNCT] NVARCHAR(3),
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for SYSTCOL_XREF.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systcol_xref')
BEGIN
    CREATE TABLE [systcol_xref] (
     [SYSTCOL] NVARCHAR(10),
 [PSYSTCOL] NVARCHAR(10),
 [PRK1SCX] INT
    );
END
GO


-- Creating table for FOXPROGREEKKEY.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'foxprogreekkey')
BEGIN
    CREATE TABLE [foxprogreekkey] (
     [GREEKKEY] NVARCHAR(1),
 [ASCIICHAR] NVARCHAR(1),
 [UNIQAPPEAR] NVARCHAR(1),
 [ASCIINUM] INT,
 [KEYNAME] NVARCHAR(30),
 [GREEKNUM] INT
    );
END
GO


-- Creating table for discourstrack.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'discourstrack')
BEGIN
    CREATE TABLE [discourstrack] (
     [VERSE] NVARCHAR(7),
 [RECNUM] INT,
 [REPORT] NVARCHAR(5),
 [WORD] NVARCHAR(20),
 [CTRL] NVARCHAR(23),
 [COMMENT] NVARCHAR(MAX),
 [OTI] NVARCHAR(10),
 [REASON] NVARCHAR(5)
    );
END
GO


-- Creating table for CNSTPREPORT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpreport')
BEGIN
    CREATE TABLE [cnstpreport] (
     [CNSTNUM] INT,
 [CNSTPART] NVARCHAR(1),
 [REPORT] NVARCHAR(5),
 [CNT] BIGINT,
 [UK1CNSTP] INT,
 [PRK1CNSTR] INT
    );
END
GO


-- Creating table for lemdecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemdecl')
BEGIN
    CREATE TABLE [lemdecl] (
     [PARSHDWD] NVARCHAR(23),
 [DECL] NVARCHAR(1),
 [LEXART] NVARCHAR(2)
    );
END
GO


-- Creating table for pirowtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pirowtyp')
BEGIN
    CREATE TABLE [pirowtyp] (
     [PMREP] INT,
 [STNST] NVARCHAR(1),
 [PIROWTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for MART.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mart')
BEGIN
    CREATE TABLE [mart] (
     [MART] NVARCHAR(4),
 [DESCR] NVARCHAR(80),
 [GEND] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for mjpote.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mjpote')
BEGIN
    CREATE TABLE [mjpote] (
     [BKCHAPVERS] NVARCHAR(7),
 [GNTNUM] INT,
 [MJPOTETYP] NVARCHAR(1)
    );
END
GO


-- Creating table for CONJTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'conjtyp')
BEGIN
    CREATE TABLE [conjtyp] (
     [CONJTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [ROWORD] INT,
 [CONJTYP1] NVARCHAR(1),
 [CONJFUNCS] NVARCHAR(4)
    );
END
GO


-- Creating table for prefix.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prefix')
BEGIN
    CREATE TABLE [prefix] (
     [PREFIX] NVARCHAR(18),
 [SLXPREFIX] NVARCHAR(12)
    );
END
GO


-- Creating table for SEMFUNC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'semfunc')
BEGIN
    CREATE TABLE [semfunc] (
     [SEMFUNC] NVARCHAR(5),
 [SEMDESCR] NVARCHAR(100),
 [COMMENT] NVARCHAR(MAX),
 [SPECIALUSE] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for versrep.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'versrep')
BEGIN
    CREATE TABLE [versrep] (
     [SENP] INT,
 [BKVERS] NVARCHAR(13),
 [GREL] NVARCHAR(5),
 [ACFPAIR] NVARCHAR(2),
 [REPORT] NVARCHAR(5),
 [RCNT_IN_SE] BIGINT,
 [DESCR] NVARCHAR(80),
 [RCNT_CMPLE] BIGINT
    );
END
GO


-- Creating table for PRESAORDIFS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'presaordifs')
BEGIN
    CREATE TABLE [presaordifs] (
     [PRESAORDIF] NVARCHAR(2),
 [SSLEMMA] NVARCHAR(26),
 [MSLEMMA] NVARCHAR(26),
 [PPMSLEMMA] NVARCHAR(26),
 [PPART] NVARCHAR(1),
 [MSVSTEMIW] NVARCHAR(3),
 [MSVSTEMTYP] NVARCHAR(1),
 [PPSTEMTYP] NVARCHAR(1),
 [MSLEMMA3] NVARCHAR(26),
 [PPMSLEMMA3] NVARCHAR(26),
 [MSVSTEMIW3] NVARCHAR(3),
 [MSVSTEMTP3] NVARCHAR(1),
 [PPSTEMTYP3] NVARCHAR(1),
 [PRK1PADS] INT
    );
END
GO


-- Creating table for tmpfilnam.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tmpfilnam')
BEGIN
    CREATE TABLE [tmpfilnam] (
     [TMPFILNAM] NVARCHAR(20),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for intimlev2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'intimlev2')
BEGIN
    CREATE TABLE [intimlev2] (
     [INTIMLEV] NVARCHAR(1),
 [INTIMLEV2] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [RELINTRNG1] INT,
 [RELINTRNG2] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for CODPOL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpol')
BEGIN
    CREATE TABLE [codpol] (
     [HCODPOLNUM] INT,
 [CODPOLNUM] INT,
 [CORD] NVARCHAR(9),
 [LEV] INT,
 [POLDESCR] NVARCHAR(100),
 [CORDLET] NVARCHAR(1),
 [CORDNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [VALIDATE] NVARCHAR(1),
 [DESCRMEMO] NVARCHAR(MAX),
 [CODPOLCMPL] BIT
    );
END
GO


-- Creating table for iacctypdub.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctypdub')
BEGIN
    CREATE TABLE [iacctypdub] (
     [IACCTYPDUB] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [IACCTYP] NVARCHAR(1),
 [ACCLINKTP5] NVARCHAR(1),
 [LINKBREAK] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for exhits.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exhits')
BEGIN
    CREATE TABLE [exhits] (
     [SQLNUM] INT,
 [RECNUM] INT,
 [EXCOD] NVARCHAR(1)
    );
END
GO


-- Creating table for hfuncdet.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hfuncdet')
BEGIN
    CREATE TABLE [hfuncdet] (
     [HFUNC] NVARCHAR(1),
 [LXCAT] NVARCHAR(1),
 [ADFUNC] NVARCHAR(1),
 [BDFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [HFUNCPOL] INT,
 [HFUNCPOL2] INT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for refcmpl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refcmpl')
BEGIN
    CREATE TABLE [refcmpl] (
     [VERS1] NVARCHAR(7),
 [VERS2] NVARCHAR(7),
 [BK] INT,
 [PERIOD1] INT,
 [PERIOD2] INT,
 [FIRSTCMPL] DATE
    );
END
GO


-- Creating table for artic.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'artic')
BEGIN
    CREATE TABLE [artic] (
     [ARTIC] NVARCHAR(1),
 [ADESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [PCT] INT
    );
END
GO


-- Creating table for ELDECLGEND.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldeclgend')
BEGIN
    CREATE TABLE [eldeclgend] (
     [ELDECL] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [CNT] BIGINT,
 [PCT] INT,
 [MLXDECLGND] INT
    );
END
GO


-- Creating table for PCFPAIR.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pcfpair')
BEGIN
    CREATE TABLE [pcfpair] (
     [FILNAM1] NVARCHAR(20),
 [PFILNAM1] NVARCHAR(20),
 [UK1PCF] INT
    );
END
GO


-- Creating table for vvtype_vvrlabltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype_vvrlabltyp')
BEGIN
    CREATE TABLE [vvtype_vvrlabltyp] (
     [VVTYPE] NVARCHAR(1),
 [VVRLABLTYP] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for fivecat.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fivecat')
BEGIN
    CREATE TABLE [fivecat] (
     [HFUNC] NVARCHAR(1),
 [LXCAT] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [EHFUNC] NVARCHAR(1),
 [IHFUNC] NVARCHAR(1),
 [IHFUNC2] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for LEXEME.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexeme')
BEGIN
    CREATE TABLE [lexeme] (
     [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [UK1LEX] INT,
 [LXCLASS] NVARCHAR(1),
 [GEND2N] NVARCHAR(1),
 [PRONADJ] NVARCHAR(1),
 [PREDPOS] NVARCHAR(1),
 [POSTPOS] NVARCHAR(1),
 [NEGMO] NVARCHAR(1),
 [LR] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PPT] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [CMPR] NVARCHAR(1),
 [LSYNTMORPH] NVARCHAR(1),
 [PRONTYP] NVARCHAR(1),
 [LEXTYP] NVARCHAR(1),
 [CONJTYP] NVARCHAR(1),
 [REFADVSW] NVARCHAR(1),
 [INTERROGAT] NVARCHAR(1),
 [SSUPPLET] NVARCHAR(1),
 [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(4),
 [LXPREFIX] NVARCHAR(12),
 [SPREP] NVARCHAR(4),
 [SPREP1] NVARCHAR(4),
 [APRIV] BIT,
 [LXSUFFIX] NVARCHAR(4),
 [JSUBST] NVARCHAR(1),
 [SUBSTGEND] NVARCHAR(1),
 [FOREIGN] NVARCHAR(1),
 [LXMARKRTYP] NVARCHAR(1),
 [LCLITICTYP] NVARCHAR(1),
 [CC] INT,
 [GRCOLATE] NVARCHAR(20),
 [WSTYP] NVARCHAR(1),
 [MPREPOPTYP] NVARCHAR(1),
 [LREQREP2] NVARCHAR(1),
 [GENOBJ] NVARCHAR(1),
 [DATOBJ] NVARCHAR(1),
 [DETERM] NVARCHAR(1),
 [TMP] NVARCHAR(1),
 [LOCTMP] NVARCHAR(1),
 [CONDIT] BIT,
 [BMAIN] BIT,
 [LEXORD] INT,
 [CNT] BIGINT,
 [NUMVAL] INT,
 [ATTRSCALE] INT,
 [PARSCLASS] NVARCHAR(1),
 [UK1SSMPL] INT,
 [UK1PI] INT,
 [VNOUN] NVARCHAR(1),
 [PRIORPC] NVARCHAR(1),
 [TERMINALEX] BIT,
 [STRONGADV] NVARCHAR(1),
 [UNCOMPOUND] BIT
    );
END
GO


-- Creating table for advtype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'advtype')
BEGIN
    CREATE TABLE [advtype] (
     [ADVTYPE1] NVARCHAR(1),
 [ADVTYPE] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for osc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'osc')
BEGIN
    CREATE TABLE [osc] (
     [OSC] NVARCHAR(1),
 [OSCNAME] NVARCHAR(12),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for syntxerr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxerr')
BEGIN
    CREATE TABLE [syntxerr] (
     [SQLNUM] INT,
 [GNTNUM] INT,
 [EXCEP1] NVARCHAR(5),
 [EXCEP2] NVARCHAR(5),
 [SQLERR] BIT,
 [PRK1SNTXER] INT
    );
END
GO


-- Creating table for drel.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'drel')
BEGIN
    CREATE TABLE [drel] (
     [DREL] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT
    );
END
GO


-- Creating table for fknot.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fknot')
BEGIN
    CREATE TABLE [fknot] (
     [PFILNAM] NVARCHAR(30),
 [UKNUM] INT,
 [CFILNAM] NVARCHAR(30),
 [FAIL] INT,
 [FKSQL] NVARCHAR(MAX),
 [FKSQLREV] NVARCHAR(MAX),
 [KEEPEXEMPT] INT
    );
END
GO


-- Creating table for exrepderiv.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exrepderiv')
BEGIN
    CREATE TABLE [exrepderiv] (
     [GNTNUM] INT,
 [EXDERIVTYP] NVARCHAR(1)
    );
END
GO


-- Creating table for DIACRIT6.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'diacrit6')
BEGIN
    CREATE TABLE [diacrit6] (
     [DIACRIT6] NVARCHAR(6),
 [FGACC] NVARCHAR(1),
 [GCACCPOS] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [GCACCPOS2] NVARCHAR(1),
 [GCELISION] NVARCHAR(1),
 [GCCRASIS] NVARCHAR(1)
    );
END
GO


-- Creating table for mjstructyp_lxclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mjstructyp_lxclass')
BEGIN
    CREATE TABLE [mjstructyp_lxclass] (
     [ACDFUNC] NVARCHAR(1),
 [LXCLASS] NVARCHAR(1),
 [MJSTRUCTYP] NVARCHAR(2),
 [PRK1MJSP] INT
    );
END
GO


-- Creating table for INSTANC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'instanc')
BEGIN
    CREATE TABLE [instanc] (
     [IWORD] NVARCHAR(23),
 [PARS7] NVARCHAR(7),
 [SSMPL] NVARCHAR(20),
 [LEMPROFIL] NVARCHAR(23),
 [LEXART] NVARCHAR(2),
 [DECL] NVARCHAR(1),
 [PPART] NVARCHAR(1),
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [MOOD] NVARCHAR(1),
 [PERS] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [PTCLEMMA] NVARCHAR(20),
 [LXPREFIX] NVARCHAR(12),
 [LXSUFFIX] NVARCHAR(4),
 [CJUG] NVARCHAR(1),
 [ORIGSPEL] NVARCHAR(20),
 [PREFIX] NVARCHAR(16),
 [TRUNK] NVARCHAR(24),
 [BACK] NVARCHAR(10),
 [TERMIN] NVARCHAR(12),
 [POSTCOMP] NVARCHAR(8),
 [PTRUNK] NVARCHAR(22),
 [PPLEMMA] NVARCHAR(20),
 [UPPER] NVARCHAR(1),
 [FOREIGN] NVARCHAR(1),
 [CACCTYP] NVARCHAR(1),
 [WLEN] INT,
 [INFLC] NVARCHAR(34),
 [IWORD2] NVARCHAR(23),
 [ELDECL] NVARCHAR(2),
 [SUBDECL] NVARCHAR(1),
 [JSUBST] NVARCHAR(1),
 [BTYPE] NVARCHAR(2),
 [BGEND] NVARCHAR(1),
 [SECJUG] NVARCHAR(1),
 [SECPTRUNK] NVARCHAR(1),
 [IACC] NVARCHAR(3),
 [TERMEXCEP] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [AUG] NVARCHAR(1),
 [AUG1] NVARCHAR(5),
 [AUG2] NVARCHAR(7),
 [AUGEXCEP] NVARCHAR(1),
 [SECAUG] NVARCHAR(1),
 [VSLEMMA] NVARCHAR(20),
 [VSLEMMAVAR] NVARCHAR(1),
 [TYP13LX] NVARCHAR(3),
 [TYP13] NVARCHAR(3),
 [LXCJUG] NVARCHAR(3),
 [IWORDU] NVARCHAR(42),
 [PTCACC] NVARCHAR(2),
 [SSACC] NVARCHAR(2),
 [PTCSACC] NVARCHAR(2),
 [SSART] NVARCHAR(2),
 [SSLCLASS] NVARCHAR(1),
 [SSUPPER] NVARCHAR(1),
 [MSLEMMA] NVARCHAR(20),
 [MSACC] NVARCHAR(2),
 [MLEMMA] NVARCHAR(23),
 [MSART] NVARCHAR(2),
 [MSDECL] NVARCHAR(1),
 [MDECL] NVARCHAR(2),
 [PPACC] NVARCHAR(2),
 [PPSMPL] NVARCHAR(20),
 [PPSACC] NVARCHAR(2),
 [LXCLASS] NVARCHAR(1),
 [DBTYPE] NVARCHAR(2),
 [DTRUNK] NVARCHAR(22),
 [PTCSLEMMA] NVARCHAR(20),
 [LEXARTU] NVARCHAR(5),
 [LEMU] NVARCHAR(42),
 [NONINDIC] NVARCHAR(3),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for declhdwd.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'declhdwd')
BEGIN
    CREATE TABLE [declhdwd] (
     [LXPREFIX] NVARCHAR(12),
 [PTCSLEMMA] NVARCHAR(20),
 [LXSUFFIX] NVARCHAR(4),
 [LEXART] NVARCHAR(2),
 [UPPER] NVARCHAR(1),
 [DECLHDWD] NVARCHAR(20),
 [LEMPROFIL] NVARCHAR(23),
 [SSMPL] NVARCHAR(20),
 [CLASS] NVARCHAR(1),
 [ELDECL] NVARCHAR(2),
 [PREFIX] NVARCHAR(16),
 [TRUNK] NVARCHAR(24),
 [PPART] NVARCHAR(1),
 [PPARTHDWD] NVARCHAR(20),
 [PTRUNK] NVARCHAR(22),
 [BTYPE] NVARCHAR(2),
 [DECLACC] NVARCHAR(2),
 [NONINDIC] NVARCHAR(3),
 [SSACC] NVARCHAR(2),
 [DACC] NVARCHAR(2),
 [DPCLAS] NVARCHAR(1),
 [DDECL] NVARCHAR(1),
 [SSART] NVARCHAR(2),
 [SSLCLASS] NVARCHAR(1),
 [SSUPPER] NVARCHAR(1),
 [MSLEMMA] NVARCHAR(20),
 [MSACC] NVARCHAR(2),
 [MLEMMA] NVARCHAR(23),
 [MSART] NVARCHAR(2),
 [MSDECL] NVARCHAR(1),
 [MDECL] NVARCHAR(2),
 [PPACC] NVARCHAR(2),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for CODPOLHIER.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpolhier')
BEGIN
    CREATE TABLE [codpolhier] (
     [CODPOLNUM] INT,
 [CODPOLNUM2] INT,
 [CODPOLORD] NVARCHAR(1)
    );
END
GO


-- Creating table for gvdcc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gvdcc')
BEGIN
    CREATE TABLE [gvdcc] (
     [GREL] NVARCHAR(5),
 [VERBTYPE] NVARCHAR(1),
 [DISCLEM] BIT,
 [G4CLASS] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [GREL2DET] INT,
 [GREL4DET] INT,
 [CNT] BIGINT,
 [GVDCC] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for gclet.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gclet')
BEGIN
    CREATE TABLE [gclet] (
     [GCLET] NVARCHAR(1),
 [LETTERNAM] NVARCHAR(80)
    );
END
GO


-- Creating table for exapproved.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exapproved')
BEGIN
    CREATE TABLE [exapproved] (
     [SQLNUM] INT,
 [GNTNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [EXRUL] INT,
 [PRK1EXAP] INT
    );
END
GO


-- Creating table for GRAMSOURC_DEF.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramsourc_def')
BEGIN
    CREATE TABLE [gramsourc_def] (
     [SOURCE] NVARCHAR(5),
 [GTERM] NVARCHAR(80),
 [GTERM_DEF] NVARCHAR(MAX),
 [PAGE] INT,
 [DRCOMPAT] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PRK1GSDEF] INT
    );
END
GO


-- Creating table for pplemmau.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pplemmau')
BEGIN
    CREATE TABLE [pplemmau] (
     [PPLEMMA] NVARCHAR(26),
 [PPLEMMAU] NVARCHAR(42)
    );
END
GO


-- Creating table for filtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filtyp')
BEGIN
    CREATE TABLE [filtyp] (
     [FILTYPE] NVARCHAR(1),
 [FILTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [COLTOPIC] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for GRELATION.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'grelation')
BEGIN
    CREATE TABLE [grelation] (
     [RELTYP] NVARCHAR(2),
 [SYST] NVARCHAR(1),
 [COLNAM] NVARCHAR(10),
 [FILNAM] NVARCHAR(20),
 [COMMENT] NVARCHAR(MAX),
 [DESCRIP] NVARCHAR(120),
 [SQLNUMLIST] NVARCHAR(80),
 [ROWORD] INT,
 [WD1COLNAM] NVARCHAR(10),
 [FCOLNUM] INT
    );
END
GO


-- Creating table for TIDHIER.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tidhier')
BEGIN
    CREATE TABLE [tidhier] (
     [TID] INT,
 [TID2] INT,
 [TERMORD] NVARCHAR(1),
 [PRK1TID] INT
    );
END
GO


-- Creating table for ACDFUNC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acdfunc')
BEGIN
    CREATE TABLE [acdfunc] (
     [ACDFUNC] NVARCHAR(1),
 [AC] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [XHFUNC] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [REPDER4] NVARCHAR(MAX)
    );
END
GO


-- Creating table for COL5VALN1S.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'col5valn1s')
BEGIN
    CREATE TABLE [col5valn1s] (
     [GNTNUM] INT,
 [COL5NAMN1] NVARCHAR(10),
 [COL5VALN1] INT,
 [PRK1COL5V] INT
    );
END
GO


-- Creating table for markerold.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'markerold')
BEGIN
    CREATE TABLE [markerold] (
     [MARKORD1] INT,
 [MARKORD2] INT,
 [LXCLASS] NVARCHAR(1),
 [UPFUNC] NVARCHAR(1),
 [MARKERTYP1] NVARCHAR(1),
 [MARKERTYP2] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [FCONJ] NVARCHAR(5),
 [PRONTYP] NVARCHAR(1),
 [INTERROGAT] NVARCHAR(1),
 [POSTPOS] NVARCHAR(1)
    );
END
GO


-- Creating table for ASTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'astyp')
BEGIN
    CREATE TABLE [astyp] (
     [ROWORD] INT,
 [ASTYP] NVARCHAR(5),
 [ASTYP1] NVARCHAR(3),
 [ASMPOSSTR] NVARCHAR(5),
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for mencnst.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mencnst')
BEGIN
    CREATE TABLE [mencnst] (
     [MENCNST] NVARCHAR(1),
 [MENCNST1] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT
    );
END
GO


-- Creating table for cnstn.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstn')
BEGIN
    CREATE TABLE [cnstn] (
     [CNSTN0] INT,
 [CNSTN] INT,
 [DESCR] NVARCHAR(80),
 [CNSTKAI] NVARCHAR(1),
 [CNSTNSQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [SENCMPL] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for sqlrun.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqlrun')
BEGIN
    CREATE TABLE [sqlrun] (
     [SQLNUM] INT
    );
END
GO


-- Creating table for MSCJUG.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mscjug')
BEGIN
    CREATE TABLE [mscjug] (
     [MSCJUG] NVARCHAR(3),
 [MIW] NVARCHAR(1),
 [AORCJUG] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [MSCJUG6] NVARCHAR(6),
 [CNT] BIGINT,
 [MSLEMMA] NVARCHAR(26),
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for PTCDOMAIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcdomain')
BEGIN
    CREATE TABLE [ptcdomain] (
     [PTCDOMAIN] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [PPART] NVARCHAR(1),
 [TENS] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for acclink.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acclink')
BEGIN
    CREATE TABLE [acclink] (
     [GNTNUM] INT,
 [ACCHAIN] INT,
 [IACCTYPDUO] NVARCHAR(2),
 [ACCLINKTYP] NVARCHAR(1),
 [ACCLINKTP5] NVARCHAR(1),
 [ENCLINKTYP] INT,
 [ACCRUL2] INT
    );
END
GO


-- Creating table for lemmaold.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmaold')
BEGIN
    CREATE TABLE [lemmaold] (
     [LEMMA] NVARCHAR(26),
 [CNT] BIGINT
    );
END
GO


-- Creating table for enclinktyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'enclinktyp')
BEGIN
    CREATE TABLE [enclinktyp] (
     [ENCLINKTYP] INT,
 [DESCR] NVARCHAR(80),
 [IACCTYP] NVARCHAR(1),
 [ENCLINKTP0] NVARCHAR(1),
 [IACCTYP2] NVARCHAR(1),
 [CARAPTYP7] NVARCHAR(1),
 [ACCRUL2] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for CORELEV.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corelev')
BEGIN
    CREATE TABLE [corelev] (
     [CORELEV] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for cnstn5.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstn5')
BEGIN
    CREATE TABLE [cnstn5] (
     [CNSTNP] INT,
 [CNSTGRP] INT,
 [GNTNUM] INT,
 [PRK1CNSTNP] INT
    );
END
GO


-- Creating table for subfilnum.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subfilnum')
BEGIN
    CREATE TABLE [subfilnum] (
     [FILNAM] NVARCHAR(20),
 [UKWHERE] NVARCHAR(100),
 [SUBFILNUM] INT,
 [SDESCR] NVARCHAR(80),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for WELLKNOWNWORDS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wellknownwords')
BEGIN
    CREATE TABLE [wellknownwords] (
     [LEMMA] NVARCHAR(26),
 [GNTNUM] INT
    );
END
GO


-- Creating table for SGLFKEY.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sglfkey')
BEGIN
    CREATE TABLE [sglfkey] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [SGLFKSQL] NVARCHAR(MAX),
 [FKEY1COL] INT,
 [PRK1SGLFK] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for GRAMTAG_ATTRIB.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramtag_attrib')
BEGIN
    CREATE TABLE [gramtag_attrib] (
     [COLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for completory.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'completory')
BEGIN
    CREATE TABLE [completory] (
     [HCADJUNCT] INT,
 [GNTNUM] INT,
 [COMPLEMTYP] NVARCHAR(1),
 [PRK1COMPL] INT
    );
END
GO


-- Creating table for ccnext.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ccnext')
BEGIN
    CREATE TABLE [ccnext] (
     [CC] INT
    );
END
GO


-- Creating table for OTO_OC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'oto_oc')
BEGIN
    CREATE TABLE [oto_oc] (
     [BKCHAPVERS] NVARCHAR(7),
 [OTOFUNC] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [REPORT] NVARCHAR(5),
 [PRK1OTO] INT
    );
END
GO


-- Creating table for ACCRULE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrule')
BEGIN
    CREATE TABLE [accrule] (
     [ACCRUL0] INT,
 [ACCRULE] INT,
 [DESCR] NVARCHAR(80),
 [ISOSYL] NVARCHAR(1),
 [CACCTYPSE] NVARCHAR(5),
 [ACCTRESOLV] NVARCHAR(1),
 [GNTCNT] BIGINT,
 [INFLCNT] BIGINT,
 [GNTPCT] INT,
 [INFLPCT] INT,
 [COMMENT] NVARCHAR(MAX),
 [ACCESQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for OPENOFFICE_FILES.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'openoffice_files')
BEGIN
    CREATE TABLE [openoffice_files] (
     [OOFILNUM] INT,
 [OOFILNAM] NVARCHAR(80),
 [OOPATHNUM] INT,
 [IMPORT] INT
    );
END
GO


-- Creating table for vvtype_coltyp2_xref.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype_coltyp2_xref')
BEGIN
    CREATE TABLE [vvtype_coltyp2_xref] (
     [VVTYPE] NVARCHAR(1),
 [COLTYP2] NVARCHAR(1),
 [COLTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [MIN_COLNAM] NVARCHAR(10),
 [MAX_COLNAM] NVARCHAR(10),
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for WWREL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wwrel')
BEGIN
    CREATE TABLE [wwrel] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [GRPCOLNAM] NVARCHAR(10),
 [PCOLNAM] NVARCHAR(10),
 [WWRELTYP] NVARCHAR(1),
 [ROWORD] INT,
 [FCOLNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [WWRELSQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for PARSHDWD.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parshdwd')
BEGIN
    CREATE TABLE [parshdwd] (
     [PARSHDWD] NVARCHAR(23),
 [LEMPROFIL] NVARCHAR(23),
 [LEXART] NVARCHAR(2)
    );
END
GO


-- Creating table for nmstwords.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nmstwords')
BEGIN
    CREATE TABLE [nmstwords] (
     [NMSTWORD] NVARCHAR(26),
 [MSTWORD] NVARCHAR(26),
 [NSTREAS] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1NMSTW] INT
    );
END
GO


-- Creating table for HLEMREPSEM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hlemrepsem')
BEGIN
    CREATE TABLE [hlemrepsem] (
     [LEMMA] NVARCHAR(26),
 [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [CNT] BIGINT,
 [UK1REPSEM] INT,
 [UK1HLRS] INT
    );
END
GO


-- Creating table for TYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'typ')
BEGIN
    CREATE TABLE [typ] (
     [TYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT
    );
END
GO


-- Creating table for TOCFCOLGRAMTAG.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfcolgramtag')
BEGIN
    CREATE TABLE [tocfcolgramtag] (
     [COLNAM] NVARCHAR(10),
 [VAL1] NVARCHAR(5),
 [GRAMTAG] INT,
 [PRK1TOCGT] INT,
 [GRAMTAG1] NVARCHAR(1)
    );
END
GO


-- Creating table for CNT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnt')
BEGIN
    CREATE TABLE [cnt] (
     [COLNAM] NVARCHAR(10),
 [FROMFIL] NVARCHAR(20),
 [INTOFIL] NVARCHAR(20),
 [WHOLESQL] NVARCHAR(MAX),
 [CNTPRG] NVARCHAR(MAX),
 [COLINFROM] BIT,
 [CNTALL] NVARCHAR(1),
 [CNTTYP] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for unit.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'unit')
BEGIN
    CREATE TABLE [unit] (
     [IS] INT,
 [UNIT] INT,
 [CNT] BIGINT,
 [HUGNTNUM] INT
    );
END
GO


-- Creating table for ciupfunc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ciupfunc')
BEGIN
    CREATE TABLE [ciupfunc] (
     [CIUPFUNC] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for LEEDY.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'leedy')
BEGIN
    CREATE TABLE [leedy] (
     [BKCHAPVERS] NVARCHAR(7),
 [AGREE] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PASSAGE] NVARCHAR(50),
 [LEEDY_ISSU] NVARCHAR(50),
 [PRK1LEED] INT
    );
END
GO


-- Creating table for verslist.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verslist')
BEGIN
    CREATE TABLE [verslist] (
     [BKVERS] NVARCHAR(13),
 [SENP] INT,
 [PERIODCMPL] NVARCHAR(1),
 [REFCMPL] NVARCHAR(1)
    );
END
GO


-- Creating table for replicens.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'replicens')
BEGIN
    CREATE TABLE [replicens] (
     [FILNAM] NVARCHAR(30),
 [COLNAM] NVARCHAR(30),
 [REPORT] NVARCHAR(5)
    );
END
GO


-- Creating table for bkchapvers.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bkchapvers')
BEGIN
    CREATE TABLE [bkchapvers] (
     [BKCHAP] NVARCHAR(4),
 [BKCHAPVERS] NVARCHAR(7),
 [ROWORD7] INT
    );
END
GO


-- Creating table for VERBTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verbtyp')
BEGIN
    CREATE TABLE [verbtyp] (
     [LEMMA] NVARCHAR(26),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for LEMMA_ALIAS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemma_alias')
BEGIN
    CREATE TABLE [lemma_alias] (
     [LEMMA] NVARCHAR(26),
 [LEMMA2] NVARCHAR(26),
 [EQUALT] NVARCHAR(1),
 [LXCLASS] NVARCHAR(1),
 [LXCLASS2] NVARCHAR(1),
 [PRK1LEMAL] INT
    );
END
GO


-- Creating table for notes.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'notes')
BEGIN
    CREATE TABLE [notes] (
     [BKCHAPVERS] NVARCHAR(7),
 [NDESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [RESOLVED] NVARCHAR(1),
 [GNTNUMA] INT,
 [GNTNUMB] INT,
 [GNTNUMC] INT,
 [ELGNTNUM] INT,
 [REFGNTNUM] INT,
 [OTODIF] NVARCHAR(1),
 [LEEDYDIF] NVARCHAR(1),
 [CC] INT,
 [SENP] INT,
 [PRK1NOTES] INT,
 [ARTSQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for rephfunc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rephfunc')
BEGIN
    CREATE TABLE [rephfunc] (
     [REPHFUNC] NVARCHAR(1),
 [REPHFUNCNM] NVARCHAR(14),
 [OSC] NVARCHAR(1),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for MENGRP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mengrp')
BEGIN
    CREATE TABLE [mengrp] (
     [MENGRP] INT
    );
END
GO


-- Creating table for ASCTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asctyp')
BEGIN
    CREATE TABLE [asctyp] (
     [ACFPAIR] NVARCHAR(2),
 [ASMTYPPOS] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1ASCTYP] INT
    );
END
GO


-- Creating table for accrul2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul2')
BEGIN
    CREATE TABLE [accrul2] (
     [ACCSECT] INT,
 [ACCRUL2] INT,
 [ACCRUL2ORD] INT,
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80),
 [ACC2SQL] NVARCHAR(MAX),
 [IPACCTYP] NVARCHAR(1),
 [GRAVACUT] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [AFTB4] NVARCHAR(1),
 [PCT] INT
    );
END
GO


-- Creating table for antpt.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'antpt')
BEGIN
    CREATE TABLE [antpt] (
     [ANTPT] INT,
 [NAME] NVARCHAR(35),
 [LEMPROFIL] NVARCHAR(23),
 [RECNUM] INT
    );
END
GO


-- Creating table for illustrations.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'illustrations')
BEGIN
    CREATE TABLE [illustrations] (
     [BKCHAPVERS] NVARCHAR(7),
 [ILLUSTRAT] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1ILLUS] INT
    );
END
GO


-- Creating table for GRAMSOURC_OVER.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramsourc_over')
BEGIN
    CREATE TABLE [gramsourc_over] (
     [SOURCE] NVARCHAR(5),
 [OVER] NVARCHAR(22),
 [UNDER] NVARCHAR(22),
 [SECRET] NVARCHAR(1),
 [PAGE] INT,
 [COMMENT] NVARCHAR(MAX),
 [DRCOMPAT] NVARCHAR(1),
 [PRK1GCOV] INT
    );
END
GO


-- Creating table for evers2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'evers2')
BEGIN
    CREATE TABLE [evers2] (
     [LEV] INT,
 [SEQN] INT,
 [RANK] BIGINT,
 [ICN] INT,
 [RN] INT,
 [VERSE] NVARCHAR(7),
 [WORD] NVARCHAR(20),
 [REPORT] NVARCHAR(5),
 [PHRAS] NVARCHAR(5),
 [GRAMCLAS] NVARCHAR(1),
 [RECNUM] INT,
 [BK] INT,
 [SEN] INT,
 [RNW] INT,
 [PERIOD] INT,
 [HIER] NVARCHAR(60),
 [SECTION] NVARCHAR(60),
 [DIVISION] INT,
 [DIVNO] INT
    );
END
GO


-- Creating table for stnst.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stnst')
BEGIN
    CREATE TABLE [stnst] (
     [STNST] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [STNSTM] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for imarkerxr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'imarkerxr')
BEGIN
    CREATE TABLE [imarkerxr] (
     [IMARKERXR] INT,
 [IMARKER] INT,
 [MGNTNUM] INT
    );
END
GO


-- Creating table for nuacc_clitirreg.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nuacc_clitirreg')
BEGIN
    CREATE TABLE [nuacc_clitirreg] (
     [NUACIRREG] INT,
 [GNTNUM] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ANCLIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'anclin')
BEGIN
    CREATE TABLE [anclin] (
     [ANCLIN] INT,
 [GENS] INT,
 [DESFILNAM] NVARCHAR(20),
 [ANCFILNAM] NVARCHAR(20),
 [DSCNTMINUS] NVARCHAR(1),
 [ANCTMINUS] NVARCHAR(1),
 [PIVOTS] INT
    );
END
GO


-- Creating table for USCATTR5_SYNOPSIS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uscattr5_synopsis')
BEGIN
    CREATE TABLE [uscattr5_synopsis] (
     [LXCAT] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [DHCFUNC] NVARCHAR(1),
 [NHCFUNC] NVARCHAR(1),
 [OSC] NVARCHAR(1),
 [PRK1SYNOPS] INT
    );
END
GO


-- Creating table for parstyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parstyp')
BEGIN
    CREATE TABLE [parstyp] (
     [PARSTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [M4CLASS] NVARCHAR(1)
    );
END
GO


-- Creating table for scrfilter2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrfilter2')
BEGIN
    CREATE TABLE [scrfilter2] (
     [ACFPAIR] NVARCHAR(2),
 [GREL] NVARCHAR(5),
 [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [LEMMA] NVARCHAR(26),
 [DFUNC] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [LXCLASS] NVARCHAR(1),
 [LXCAT] NVARCHAR(1)
    );
END
GO


-- Creating table for claustyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'claustyp')
BEGIN
    CREATE TABLE [claustyp] (
     [CLAUSTYP] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [CLASS] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for relintim.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'relintim')
BEGIN
    CREATE TABLE [relintim] (
     [RELINTOUTL] NVARCHAR(10),
 [RELINTRANG] NVARCHAR(35),
 [RELINTNAM] NVARCHAR(40),
 [RANATOMY] NVARCHAR(1),
 [RELINTORD] INT
    );
END
GO


-- Creating table for gramcord_change.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramcord_change')
BEGIN
    CREATE TABLE [gramcord_change] (
     [VERSE] NVARCHAR(7),
 [GNTNUM] INT,
 [SEQ] INT,
 [CHFIELD] NVARCHAR(30),
 [OLDVAL] NVARCHAR(10),
 [NEWVAL] NVARCHAR(10),
 [LEMMA] NVARCHAR(26),
 [LEMMA1] NVARCHAR(26),
 [CHJUSTIF] NVARCHAR(MAX),
 [ERRORORIG] NVARCHAR(1),
 [ACCCH] NVARCHAR(1)
    );
END
GO


-- Creating table for exfields.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exfields')
BEGIN
    CREATE TABLE [exfields] (
     [SQLNUM] INT,
 [EXCOD] NVARCHAR(1),
 [EXFIELDS] NVARCHAR(20),
 [SQLTYP] INT
    );
END
GO


-- Creating table for rcase.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rcase')
BEGIN
    CREATE TABLE [rcase] (
     [RCASE] NVARCHAR(1),
 [RCASEDESCR] NVARCHAR(60),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for ACCTYPS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acctyps')
BEGIN
    CREATE TABLE [acctyps] (
     [ACCTYPS] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT
    );
END
GO


-- Creating table for stlxcjug_termin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stlxcjug_termin')
BEGIN
    CREATE TABLE [stlxcjug_termin] (
     [LXCJUG] NVARCHAR(3),
 [PARS7] NVARCHAR(7),
 [CJUG] NVARCHAR(1),
 [BACK] NVARCHAR(10),
 [TERMIN] NVARCHAR(12),
 [TERMEXCEP] NVARCHAR(1),
 [SECJUG] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for role.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'role')
BEGIN
    CREATE TABLE [role] (
     [ROLE] NVARCHAR(1),
 [ROLENAME] NVARCHAR(20),
 [DEFAULT] NVARCHAR(10),
 [INVERSION] NVARCHAR(10),
 [DIRECTION] NVARCHAR(30),
 [RCATTYP] NVARCHAR(11),
 [RFUNCTYP] NVARCHAR(11)
    );
END
GO


-- Creating table for RTREEOUTLIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rtreeoutlin')
BEGIN
    CREATE TABLE [rtreeoutlin] (
     [RORD] NVARCHAR(9),
 [LEV] INT,
 [ACFPAIR] NVARCHAR(2),
 [DFUNC] NVARCHAR(1),
 [HGREL] NVARCHAR(5),
 [GREL] NVARCHAR(5),
 [REPORT] NVARCHAR(5),
 [RTREEDESCR] NVARCHAR(100),
 [CNT] BIGINT,
 [RTREENUM] INT
    );
END
GO


-- Creating table for DHCFUNC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dhcfunc')
BEGIN
    CREATE TABLE [dhcfunc] (
     [DHCFUNC] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT,
 [SYNTAGNAM] NVARCHAR(22)
    );
END
GO


-- Creating table for dustyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dustyp')
BEGIN
    CREATE TABLE [dustyp] (
     [DUSTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [DUSTYPNAM] NVARCHAR(20),
 [CONVERSION] NVARCHAR(1),
 [PCT] INT
    );
END
GO


-- Creating table for drsen.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'drsen')
BEGIN
    CREATE TABLE [drsen] (
     [BK] INT,
 [PERIOD] INT,
 [DRSEN] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for lemreport.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemreport')
BEGIN
    CREATE TABLE [lemreport] (
     [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [REPORT] NVARCHAR(5),
 [UK1LEMREP] INT,
 [UK1LEX] INT
    );
END
GO


-- Creating table for CNSTFALLTHRU.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstfallthru')
BEGIN
    CREATE TABLE [cnstfallthru] (
     [CNSTNUM] INT,
 [CNSTNUM2] INT
    );
END
GO


-- Creating table for dualfkey.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualfkey')
BEGIN
    CREATE TABLE [dualfkey] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [UKCOLS] NVARCHAR(100),
 [UKWHERE] NVARCHAR(100),
 [FKEY1COL] INT,
 [UK1DUALUK] INT,
 [UK1DUALFK] INT
    );
END
GO


-- Creating table for stparsedinfl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stparsedinfl')
BEGIN
    CREATE TABLE [stparsedinfl] (
     [STWORD] NVARCHAR(26),
 [PARS7] NVARCHAR(7),
 [SSLEMMA] NVARCHAR(26),
 [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(2),
 [PPART] NVARCHAR(1),
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [MOOD] NVARCHAR(1),
 [PERS] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [PTCLEMMA] NVARCHAR(26),
 [LXPREFIX] NVARCHAR(12),
 [LXSUFFIX] NVARCHAR(4),
 [CJUG] NVARCHAR(1),
 [TRUNK] NVARCHAR(24),
 [PTRUNK] NVARCHAR(22),
 [PPLEMMA] NVARCHAR(26),
 [UPPER] NVARCHAR(1),
 [BTYPE] NVARCHAR(2),
 [SECPTRUNK] NVARCHAR(1),
 [AUG] NVARCHAR(1),
 [VSLEMMA] NVARCHAR(20),
 [VSLEMMAVAR] NVARCHAR(1),
 [TYP13LX] NVARCHAR(3),
 [TYP13] NVARCHAR(3),
 [LXCJUG] NVARCHAR(3),
 [SSART] NVARCHAR(2),
 [SSLXCLASS] NVARCHAR(1),
 [MSLEMMA] NVARCHAR(26),
 [MLEMMA] NVARCHAR(26),
 [MSART] NVARCHAR(2),
 [MSDECL] NVARCHAR(1),
 [MDECL] NVARCHAR(2),
 [PPSLEMMA] NVARCHAR(26),
 [LXCLASS] NVARCHAR(1),
 [DBTYPE] NVARCHAR(2),
 [DTRUNK] NVARCHAR(22),
 [PTCSLEMMA] NVARCHAR(26)
    );
END
GO


-- Creating table for sylw.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sylw')
BEGIN
    CREATE TABLE [sylw] (
     [SYLWORD] NVARCHAR(30),
 [MWORD] NVARCHAR(26),
 [SYLW] INT
    );
END
GO


-- Creating table for OUTLEV.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'outlev')
BEGIN
    CREATE TABLE [outlev] (
     [OUTLEV1] INT,
 [OUTLEV2] INT,
 [OUTLEV3] INT,
 [OUTLEV4] INT,
 [CNSTNUM] INT,
 [OUTLEVORD] INT,
 [OUTLEVUK] INT,
 [OUTLAB1] INT,
 [OUTLAB2] INT,
 [OUTLAB3] INT,
 [OUTLAB4] INT
    );
END
GO


-- Creating table for husc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'husc')
BEGIN
    CREATE TABLE [husc] (
     [HUSC] NVARCHAR(2),
 [USCTYP] NVARCHAR(1),
 [HLXCAT] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [FRAGMENT] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for mstword.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mstword')
BEGIN
    CREATE TABLE [mstword] (
     [MSTWORD] NVARCHAR(26)
    );
END
GO


-- Creating table for GRAMSOURC_CRITIQ.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramsourc_critiq')
BEGIN
    CREATE TABLE [gramsourc_critiq] (
     [SOURCE] NVARCHAR(5),
 [COMMENT] NVARCHAR(MAX),
 [ISSUE] NVARCHAR(100),
 [PAGE] INT,
 [PRK1ISSU] INT
    );
END
GO


-- Creating table for ACCCAT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acccat')
BEGIN
    CREATE TABLE [acccat] (
     [ACCCSECT] INT,
 [ACCCAT] INT,
 [DESCR] NVARCHAR(80),
 [ACCCATSQL] NVARCHAR(MAX),
 [INFLCNT] BIGINT,
 [GNTCNT] BIGINT,
 [INFLPCT] DECIMAL(4,1),
 [GNTPCT] DECIMAL(4,1)
    );
END
GO


-- Creating table for transv.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'transv')
BEGIN
    CREATE TABLE [transv] (
     [GNTNUM] INT,
 [REPORT] NVARCHAR(5),
 [SUBGNTNUM] INT,
 [RELNUM] NVARCHAR(1),
 [PRK1TRANSV] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for tocdim1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocdim1')
BEGIN
    CREATE TABLE [tocdim1] (
     [TOCDIM1] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for discoursctrl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'discoursctrl')
BEGIN
    CREATE TABLE [discoursctrl] (
     [LEMPROFIL] NVARCHAR(23),
 [REPORT] NVARCHAR(5),
 [CLASS] NVARCHAR(1),
 [UNIT] NVARCHAR(5),
 [CNT] BIGINT,
 [MIN_RECNUM] INT,
 [MAX_RECNUM] INT
    );
END
GO


-- Creating table for qmarkxr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qmarkxr')
BEGIN
    CREATE TABLE [qmarkxr] (
     [QMARKXR] INT,
 [QMARK] INT,
 [MGNTNUM] INT
    );
END
GO


-- Creating table for CONSTTYPP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'consttypp')
BEGIN
    CREATE TABLE [consttypp] (
     [CONSTTYP] INT,
 [CONSTTYPP] INT,
 [CONSTP] INT,
 [OPTREQ] NVARCHAR(1),
 [PARTDESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for dusc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dusc')
BEGIN
    CREATE TABLE [dusc] (
     [DUSC] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [USCTYP] NVARCHAR(1),
 [LXCAT] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for accrul0.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul0')
BEGIN
    CREATE TABLE [accrul0] (
     [ACCRUL0] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [QUANTDERIV] NVARCHAR(1),
 [INFLCNT] BIGINT,
 [INFLPCT] INT,
 [GNTCNT] BIGINT,
 [GNTPCT] INT
    );
END
GO


-- Creating table for fkey1typ.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkey1typ')
BEGIN
    CREATE TABLE [fkey1typ] (
     [FKEY1TYP] NVARCHAR(1),
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80),
 [ROWORD] INT
    );
END
GO


-- Creating table for ncodes.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ncodes')
BEGIN
    CREATE TABLE [ncodes] (
     [COLNAM] NVARCHAR(10),
 [NCODE] INT,
 [DESCR100] NVARCHAR(100),
 [CNTINCOL] BIGINT,
 [PCTINCOL] INT,
 [PRK1NCODES] INT
    );
END
GO


-- Creating table for HCFUNCSET.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hcfuncset')
BEGIN
    CREATE TABLE [hcfuncset] (
     [HCFUNCSET] NVARCHAR(2),
 [DHCFUNC] NVARCHAR(1),
 [NHCFUNC] NVARCHAR(1),
 [ROWORD] INT,
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for colvalc1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colvalc1')
BEGIN
    CREATE TABLE [colvalc1] (
     [COLNAM] NVARCHAR(30),
 [VALC1] NVARCHAR(1),
 [VC1DESCR] NVARCHAR(100),
 [COMMENT] NVARCHAR(MAX),
 [VALORD] INT,
 [CNTINCOL] BIGINT,
 [PCTINCOL] INT
    );
END
GO


-- Creating table for dbfcolignor.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dbfcolignor')
BEGIN
    CREATE TABLE [dbfcolignor] (
     [FILNAME] NVARCHAR(30),
 [TYP] NVARCHAR(10)
    );
END
GO


-- Creating table for inflection.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inflection')
BEGIN
    CREATE TABLE [inflection] (
     [PARSHDWD] NVARCHAR(23),
 [LEXART] NVARCHAR(2),
 [IWORD2] NVARCHAR(23),
 [IPROFIL] NVARCHAR(6),
 [ISYNTMORPH] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [GEND2] NVARCHAR(1),
 [GEND3] NVARCHAR(1)
    );
END
GO


-- Creating table for fgclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fgclass')
BEGIN
    CREATE TABLE [fgclass] (
     [FGCLASS] NVARCHAR(1),
 [FGCLASSNAM] NVARCHAR(30),
 [LXCAT] NVARCHAR(1),
 [NOMCLASS] NVARCHAR(1),
 [M4CLASS] NVARCHAR(1),
 [G4CLASS] NVARCHAR(1),
 [PRONOMINAL] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for chiefpp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chiefpp')
BEGIN
    CREATE TABLE [chiefpp] (
     [LEMMA] NVARCHAR(26),
 [PLEMMA] NVARCHAR(26),
 [CNT] BIGINT,
 [PRK1CHPP] INT,
 [GOV] BIT
    );
END
GO


-- Creating table for hlemlemgenappsem.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hlemlemgenappsem')
BEGIN
    CREATE TABLE [hlemlemgenappsem] (
     [REPORT] NVARCHAR(5),
 [HLEMMA] NVARCHAR(26),
 [LEMMA] NVARCHAR(26),
 [CNT] BIGINT,
 [SEMFUNC] NVARCHAR(5),
 [UK1HLLRS] INT
    );
END
GO


-- Creating table for sigthem3.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sigthem3')
BEGIN
    CREATE TABLE [sigthem3] (
     [SIGTHEM3] NVARCHAR(1),
 [SIGMATIC3] NVARCHAR(1),
 [THEMATIC3] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for FKEYSQLS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkeysqls')
BEGIN
    CREATE TABLE [fkeysqls] (
     [PFILNAM] NVARCHAR(20),
 [CFILNAM] NVARCHAR(20),
 [FKEYNUM] INT,
 [PARING] INT,
 [UKNUM] INT,
 [ERRCNT] INT,
 [FKEYSQL] NVARCHAR(MAX),
 [UK1CFILFK] INT,
 [PRK1FKEYSQ] INT
    );
END
GO


-- Creating table for entkey.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'entkey')
BEGIN
    CREATE TABLE [entkey] (
     [ENTNUM] INT,
 [FILNAM] NVARCHAR(30),
 [KEYNUM] INT,
 [COLNAM] NVARCHAR(30),
 [ROWORD] INT
    );
END
GO


-- Creating table for REPORTCNSTNUM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportcnstnum')
BEGIN
    CREATE TABLE [reportcnstnum] (
     [REPORT] NVARCHAR(5),
 [CNSTNUM] INT,
 [PRK1RCNST] INT
    );
END
GO


-- Creating table for accrul1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul1')
BEGIN
    CREATE TABLE [accrul1] (
     [ACCRUL0] INT,
 [ACCRUL1] INT,
 [DESCR] NVARCHAR(80),
 [INFLCNT] BIGINT,
 [INFLPCT] INT,
 [GNTCNT] BIGINT,
 [GNTPCT] INT,
 [MAJRUL] BIT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for kaigrpnotes.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kaigrpnotes')
BEGIN
    CREATE TABLE [kaigrpnotes] (
     [KAITYP] NVARCHAR(1),
 [SHARDINF] INT,
 [KAISUB] INT,
 [CNT] BIGINT,
 [SUMKAIGRP] BIGINT,
 [DESCR] NVARCHAR(100),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for cconstp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cconstp')
BEGIN
    CREATE TABLE [cconstp] (
     [CONST] INT,
 [CONSTP] INT,
 [OPTREQ] NVARCHAR(1),
 [PARTDESCR] NVARCHAR(80),
 [CCONSTP] INT
    );
END
GO


-- Creating table for PPSLEMMAU.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppslemmau')
BEGIN
    CREATE TABLE [ppslemmau] (
     [PPSLEMMA] NVARCHAR(26),
 [PPSLEMMAU] NVARCHAR(42)
    );
END
GO


-- Creating table for skind.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'skind')
BEGIN
    CREATE TABLE [skind] (
     [SEQ] INT,
 [VERSE] NVARCHAR(7),
 [CWORD] NVARCHAR(26),
 [CLASS] NVARCHAR(1),
 [UPFUNC] NVARCHAR(1),
 [ART] NVARCHAR(1),
 [RECNUM] INT,
 [RECNUM2] INT,
 [JPPOS11] INT,
 [JPPOS12] INT,
 [ART1] INT,
 [ART2] INT,
 [J11] INT,
 [J12] INT,
 [J21] INT,
 [J22] INT,
 [JPPOS21] INT,
 [JPPOS22] INT,
 [IRREG11] INT,
 [IRREG12] INT,
 [IRREG21] INT,
 [IRREG22] INT,
 [IRREG1TYP] NVARCHAR(1),
 [IRREG2TYP] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [PARS7] NVARCHAR(7),
 [SSLEMMA] NVARCHAR(26),
 [SKIND] INT,
 [SKINDJ1] INT,
 [SKINDJ2] INT,
 [SKINDPP1] INT,
 [SKINDPP2] INT,
 [SKIND5] INT,
 [SKIND6] INT,
 [GENPOS1] INT,
 [GENPOS2] INT,
 [POPRO1] INT,
 [POPRO2] INT,
 [GENPRED1] INT,
 [GENPRED2] INT,
 [POPROPRED1] INT,
 [POPROPRED2] INT
    );
END
GO


-- Creating table for tensmoods.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tensmoods')
BEGIN
    CREATE TABLE [tensmoods] (
     [TENSMOODS] NVARCHAR(6),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for gramtag.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramtag')
BEGIN
    CREATE TABLE [gramtag] (
     [GRAMTAG] INT,
 [GTSTMT] NVARCHAR(1)
    );
END
GO


-- Creating table for lxacfpair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxacfpair')
BEGIN
    CREATE TABLE [lxacfpair] (
     [LXACFPAIR] NVARCHAR(3),
 [LXCAT] NVARCHAR(1),
 [ACDFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [ACFPAIR] NVARCHAR(2),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for FPAIR.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fpair')
BEGIN
    CREATE TABLE [fpair] (
     [FPAIR] NVARCHAR(2),
 [DFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [RDESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for LEMMAT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmat')
BEGIN
    CREATE TABLE [lemmat] (
     [LEMMA] NVARCHAR(22),
 [LEXDIF] NVARCHAR(1),
 [FCLASS] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for ACCRUL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul')
BEGIN
    CREATE TABLE [accrul] (
     [ACCCSECT] INT,
 [ACCCAT] INT,
 [ACCRUL] INT,
 [DESCR] NVARCHAR(80),
 [CACCTYPR] NVARCHAR(1),
 [ISOSYL] NVARCHAR(1),
 [RECESDFLT] NVARCHAR(1),
 [PRMITV2] NVARCHAR(1),
 [NOBUILD] BIT,
 [INFLCNT] BIGINT,
 [GNTCNT] BIGINT,
 [INFLPCT] DECIMAL(4,1),
 [GNTPCT] DECIMAL(4,1),
 [ACCNORD] INT,
 [ACCRULSQL] NVARCHAR(MAX),
 [ACCRULSQL2] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for qmarkimarker.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qmarkimarker')
BEGIN
    CREATE TABLE [qmarkimarker] (
     [MGNTNUM] INT,
 [QSTRUCTYP] NVARCHAR(1),
 [QDERIVMETH] NVARCHAR(1)
    );
END
GO


-- Creating table for EXRULS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exruls')
BEGIN
    CREATE TABLE [exruls] (
     [EXRUL] NVARCHAR(1),
 [EXRULNAM] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [SQLNUM] INT,
 [UK1EXRUL] INT
    );
END
GO


-- Creating table for negmast.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negmast')
BEGIN
    CREATE TABLE [negmast] (
     [NEGTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for ADJTYP_PREDPOS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp_predpos')
BEGIN
    CREATE TABLE [adjtyp_predpos] (
     [ADJTYP] NVARCHAR(1),
 [PREDPOS] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for lemma1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemma1')
BEGIN
    CREATE TABLE [lemma1] (
     [LEMMA1] NVARCHAR(26),
 [CNT] BIGINT
    );
END
GO


-- Creating table for subdecl3gp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3gp')
BEGIN
    CREATE TABLE [subdecl3gp] (
     [SUBDECL3GP] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [DECLLISTP] NVARCHAR(40),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for syntxval.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxval')
BEGIN
    CREATE TABLE [syntxval] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(20),
 [COLVAL] NVARCHAR(20),
 [COLVALN] INT,
 [COLLEN] INT,
 [SQLNUM] INT,
 [RULNUM] INT
    );
END
GO


-- Creating table for TOCOUTLIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocoutlin')
BEGIN
    CREATE TABLE [tocoutlin] (
     [OUTDESCR] NVARCHAR(148),
 [CNT] BIGINT,
 [INDENT] INT,
 [ORDER1] INT,
 [GRAMTAG] INT,
 [ORDER2] INT,
 [ORDER3] NVARCHAR(5),
 [VAL1] NVARCHAR(5),
 [TOCDESCR] NVARCHAR(80),
 [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [ORDER2H] INT,
 [ORDER2D1] INT,
 [ORDER2N] INT,
 [ORDER2P] INT,
 [ORDER2EB] INT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for LARG_ALTJUST.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'larg_altjust')
BEGIN
    CREATE TABLE [larg_altjust] (
     [MSLEMMA] NVARCHAR(26),
 [PPART] NVARCHAR(1),
 [ALTJUST] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PRK1LALTJ] INT
    );
END
GO


-- Creating table for rep_decision_tree.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rep_decision_tree')
BEGIN
    CREATE TABLE [rep_decision_tree] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [RDTID] INT
    );
END
GO


-- Creating table for rchan.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rchan')
BEGIN
    CREATE TABLE [rchan] (
     [RCHAN] NVARCHAR(1),
 [FREL] NVARCHAR(2),
 [UPFUNC] NVARCHAR(1),
 [DNFUNC] NVARCHAR(1),
 [RDESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for MOOD.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mood')
BEGIN
    CREATE TABLE [mood] (
     [MOOD] NVARCHAR(1),
 [MOODTYP] NVARCHAR(1),
 [MDESC] NVARCHAR(20),
 [CLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [TENSES] NVARCHAR(6)
    );
END
GO


-- Creating table for cnstgnt.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstgnt')
BEGIN
    CREATE TABLE [cnstgnt] (
     [LEAD] NVARCHAR(1),
 [CNSTROW] INT,
 [SENTENCE] INT,
 [KAIGRP1] INT,
 [BKCHAPVERS] NVARCHAR(7),
 [WORD] NVARCHAR(20),
 [LEMMA] NVARCHAR(26),
 [CLASS] NVARCHAR(1),
 [GNTNUM] INT,
 [HDPTR] INT,
 [REPORT] NVARCHAR(5),
 [REPORT2] NVARCHAR(5),
 [GREL] NVARCHAR(5),
 [GREL2] NVARCHAR(5),
 [CLAUSTYP] NVARCHAR(5),
 [PHRAS2] NVARCHAR(5),
 [FRAGMENT] NVARCHAR(1),
 [SEMFUNC] NVARCHAR(5),
 [ARGUM] NVARCHAR(1),
 [MCLAUFTYP] NVARCHAR(1),
 [BK] INT,
 [SENP] INT,
 [PERIOD] INT,
 [KAIGRP] INT,
 [DISTLHD] NVARCHAR(1),
 [DISTLDEP] NVARCHAR(1),
 [RPTR] INT,
 [SRCPTR] INT,
 [REFREL] NVARCHAR(5),
 [ANACLASS] NVARCHAR(1),
 [SRCCLASS] NVARCHAR(1),
 [OSRCCLASS] NVARCHAR(1),
 [OSRCPTR] INT,
 [OSRC] NVARCHAR(26),
 [DEREL] NVARCHAR(5),
 [DREL] NVARCHAR(5),
 [DSRC] NVARCHAR(26),
 [EPTR] INT,
 [EREL] NVARCHAR(5),
 [ESRC] NVARCHAR(26),
 [EMOS] INT,
 [EREF] NVARCHAR(1),
 [ISRC] NVARCHAR(26),
 [REFADV] INT,
 [RESTRPTR] INT,
 [AUTOPT] NVARCHAR(3),
 [MENGRP] INT,
 [SOMEGRP] INT,
 [EQPTR] INT,
 [QNOT] NVARCHAR(1),
 [EQPTR2] INT,
 [IPERS] NVARCHAR(10),
 [IPERSALT] NVARCHAR(15),
 [PREDTYP2] INT,
 [CHIEFPD] INT,
 [ELLIPS] NVARCHAR(1),
 [POINT2] INT,
 [POINT3] INT,
 [ELJUST] NVARCHAR(5),
 [SEQ] INT,
 [LONGBRAC] NVARCHAR(1),
 [RN] INT,
 [GNTNUM2] INT,
 [GNTNUM3] INT,
 [TGNTNUM] INT,
 [OGNTNUM] INT,
 [GEND] NVARCHAR(1),
 [GENDDER] NVARCHAR(1),
 [GENDEXCEP] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [NUMBDER] NVARCHAR(1),
 [NUMBEXCEP] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [CASEDER] NVARCHAR(1),
 [CASEDERNUM] INT,
 [CASEXCEP] NVARCHAR(1),
 [CASEGOV] NVARCHAR(1),
 [PERS] NVARCHAR(1),
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [TV] NVARCHAR(2),
 [MOOD] NVARCHAR(1),
 [PARS7] NVARCHAR(7),
 [TRUEPASS] NVARCHAR(1),
 [LXCLASS] NVARCHAR(1),
 [LXCAT] NVARCHAR(1),
 [HCLASS] NVARCHAR(1),
 [HLXCAT] NVARCHAR(1),
 [NEGMO] NVARCHAR(1),
 [NEGPTR] INT,
 [NEGCPTR] INT,
 [NEGCPTR2] INT,
 [NEGJUNCT] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [FPAIR] NVARCHAR(2),
 [ACFPAIR] NVARCHAR(2),
 [DHCFUNC] NVARCHAR(1),
 [NHCFUNC] NVARCHAR(1),
 [HCFUNCSET] NVARCHAR(2),
 [APHMTYPPOS] NVARCHAR(1),
 [APHTYP] NVARCHAR(4),
 [ART] NVARCHAR(1),
 [ARTP] NVARCHAR(1),
 [CMPRTYP] NVARCHAR(1),
 [GUNITARYV] BIT,
 [MARKER] NVARCHAR(1),
 [MFPTR] INT,
 [PERIODCMPL] NVARCHAR(1),
 [REFCMPL] NVARCHAR(1),
 [ATTRSCALE] INT,
 [SRCPTR2] INT,
 [ATTRSJUST] NVARCHAR(1),
 [PNSJUST] NVARCHAR(1),
 [TISJUST] NVARCHAR(1),
 [MOODJUST] NVARCHAR(1),
 [LEXART] NVARCHAR(4),
 [INTERROG] NVARCHAR(1),
 [INTIMLEV] NVARCHAR(1),
 [WDPUNCTSTR] INT,
 [PUNCTSTR] NVARCHAR(3),
 [MJSTRUCTYP] NVARCHAR(2),
 [STRUCTYP] NVARCHAR(5),
 [LXSTRUCTYP] NVARCHAR(5),
 [LXACFPAIR] NVARCHAR(3),
 [HUSC] NVARCHAR(2),
 [HCUSC] NVARCHAR(3),
 [DUSC] NVARCHAR(2),
 [USCPAIR] NVARCHAR(4),
 [IS] INT,
 [ISCOMPON] INT,
 [UNIT] INT,
 [UNITRN] INT,
 [SECT] INT,
 [SENRN] INT,
 [COLONSEG] INT,
 [CLUSTER] INT,
 [MVLEV] INT,
 [CLAUSLEV] INT,
 [RANK] INT,
 [SIBRN] INT,
 [SECTINIS] INT,
 [ISRN] INT,
 [MVPTR] INT,
 [MCPTR] INT,
 [ASYND] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(4),
 [CLITIC] NVARCHAR(1),
 [ACCRUL] INT,
 [ACCRUL2] NVARCHAR(1),
 [NTWORD] NVARCHAR(26),
 [CNSTTRIGGR] INT,
 [SEN] INT,
 [SENPQ] INT,
 [DEPCNT] INT,
 [REPRESOL2] INT,
 [SVCORD] NVARCHAR(4),
 [VPFCORD] NVARCHAR(6),
 [PREPPRFX] NVARCHAR(1),
 [PPTO] NVARCHAR(1),
 [PPTOEX] NVARCHAR(1),
 [REFLEX] NVARCHAR(1),
 [UK1LEX] INT,
 [UK1REPCC] INT,
 [UK1SSMPL] INT,
 [UK1PI] INT,
 [UK1REPSEM] INT,
 [UK1DERIV3] INT,
 [UK1LGOVOP] INT,
 [UK1PPLA] INT,
 [UK1LRS] INT,
 [UK1HLRS] INT,
 [SETNUM] BIGINT
    );
END
GO


-- Creating table for repdates.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'repdates')
BEGIN
    CREATE TABLE [repdates] (
     [GNTNUM] INT,
 [REPORT] NVARCHAR(5),
 [REPDAT] DATE,
 [REPCHDAT] DATE,
 [ROWORD7] INT
    );
END
GO


-- Creating table for fkm.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkm')
BEGIN
    CREATE TABLE [fkm] (
     [CFILNAM] NVARCHAR(30),
 [PFILNAM] NVARCHAR(30),
 [UKNUM] INT,
 [FKMSQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [ERRCNT] INT
    );
END
GO


-- Creating table for usctyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'usctyp')
BEGIN
    CREATE TABLE [usctyp] (
     [USCTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for repsemfunc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'repsemfunc')
BEGIN
    CREATE TABLE [repsemfunc] (
     [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [CNT] BIGINT,
 [ADVTYPE] NVARCHAR(3),
 [UK1REPSEM] INT,
 [COMMENT] NVARCHAR(MAX),
 [INTIMLEV] NVARCHAR(1),
 [CA] NVARCHAR(1),
 [SREL] NVARCHAR(5)
    );
END
GO


-- Creating table for hcusc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hcusc')
BEGIN
    CREATE TABLE [hcusc] (
     [HCUSC] NVARCHAR(3),
 [LXCAT] NVARCHAR(1),
 [HCFUNCSET] NVARCHAR(2),
 [USCTYP] NVARCHAR(1),
 [DHCFUNC] NVARCHAR(1),
 [NHCFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT,
 [DESCR] NVARCHAR(80),
 [PCT] INT
    );
END
GO


-- Creating table for lxdecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxdecl')
BEGIN
    CREATE TABLE [lxdecl] (
     [LXDECL] NVARCHAR(1),
 [LXDECLNAM] NVARCHAR(40),
 [ROWORD] INT
    );
END
GO


-- Creating table for hgrel.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hgrel')
BEGIN
    CREATE TABLE [hgrel] (
     [HGREL] NVARCHAR(5),
 [GREL] NVARCHAR(5),
 [ACFPAIR] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [ROWORD3] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for JUST.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'just')
BEGIN
    CREATE TABLE [just] (
     [JUSTCODE] NVARCHAR(1),
 [COLNAM] NVARCHAR(10),
 [PCOLNAM] NVARCHAR(10),
 [DESCR] NVARCHAR(80),
 [TERMTYP] NVARCHAR(1),
 [CODPOLNUM] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for TOCPATH.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocpath')
BEGIN
    CREATE TABLE [tocpath] (
     [OUTDESCR] NVARCHAR(148),
 [COLNAM] NVARCHAR(10),
 [VAL1] NVARCHAR(5),
 [ORDER2A] INT,
 [INDENTA] INT,
 [ORDER2] INT,
 [INDENTB] INT,
 [PRK1TOCPTH] INT
    );
END
GO


-- Creating table for INTERFACE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'interface')
BEGIN
    CREATE TABLE [interface] (
     [INTERFACE] NVARCHAR(80),
 [IDATE] DATE,
 [COMMENT] NVARCHAR(MAX),
 [PRK1IFACE] INT
    );
END
GO


-- Creating table for ACCLEMMAS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acclemmas')
BEGIN
    CREATE TABLE [acclemmas] (
     [MWORD] NVARCHAR(26),
 [ACCLEMMA] NVARCHAR(26),
 [MLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [ACCMART] NVARCHAR(4),
 [CACCTYP] NVARCHAR(1),
 [LS] NVARCHAR(10),
 [ACCENT] NVARCHAR(1),
 [MSLEMMA] NVARCHAR(26),
 [CLS] NVARCHAR(11),
 [RECES] NVARCHAR(1),
 [SYLWORD] NVARCHAR(30),
 [MLEMML] NVARCHAR(1)
    );
END
GO


-- Creating table for utf8m.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8m')
BEGIN
    CREATE TABLE [utf8m] (
     [UNICODE] NVARCHAR(4),
 [UTF8M] NVARCHAR(2),
 [UTF8MHEX] NVARCHAR(5),
 [GCLET] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [ACCENT] NVARCHAR(1),
 [DIERESIS] NVARCHAR(1),
 [FINAL] NVARCHAR(1),
 [UNUSED] NVARCHAR(1),
 [CD1] INT,
 [CD2] INT,
 [COLAT] NVARCHAR(1)
    );
END
GO


-- Creating table for filordtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filordtyp')
BEGIN
    CREATE TABLE [filordtyp] (
     [FILORDTYP1] NVARCHAR(1),
 [FILORDTYP] NVARCHAR(4),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for casexcep.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'casexcep')
BEGIN
    CREATE TABLE [casexcep] (
     [CASEXCTYP] NVARCHAR(1),
 [CASEXCEP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for prefix_lxprefix.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prefix_lxprefix')
BEGIN
    CREATE TABLE [prefix_lxprefix] (
     [LXPREFIX] NVARCHAR(12),
 [PREFIX] NVARCHAR(18),
 [SLXPREFIX] NVARCHAR(12),
 [COMMENT] NVARCHAR(MAX),
 [PREFEXCEP] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1PREFX] INT
    );
END
GO


-- Creating table for ukcolnam.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ukcolnam')
BEGIN
    CREATE TABLE [ukcolnam] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [UKNUM] INT,
 [COMPORD] INT,
 [UKSOURC] NVARCHAR(1),
 [UK1UK] INT,
 [FCOLNUM] INT,
 [UK1UKCOLN] INT,
 [BASICUK] NVARCHAR(1),
 [DENS] BIT
    );
END
GO


-- Creating table for LEMMAID.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmaid')
BEGIN
    CREATE TABLE [lemmaid] (
     [LEMMAID] NVARCHAR(8),
 [CNT] BIGINT
    );
END
GO


-- Creating table for syntxrul.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxrul')
BEGIN
    CREATE TABLE [syntxrul] (
     [RULNUM] INT,
 [OBS] INT,
 [DESC] NVARCHAR(40),
 [TOPIC] NVARCHAR(40),
 [ENGRULE] NVARCHAR(MAX),
 [TECHRULE] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [SQLNUM] INT
    );
END
GO


-- Creating table for nt2mstword.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nt2mstword')
BEGIN
    CREATE TABLE [nt2mstword] (
     [NTWORD] NVARCHAR(26),
 [PARS7] NVARCHAR(7),
 [LEMMA] NVARCHAR(26),
 [MSTWORD] NVARCHAR(26),
 [STDM] NVARCHAR(1),
 [MLEMMA] NVARCHAR(26),
 [NSTREAS] NVARCHAR(1),
 [UK1NT2MST] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for colvaln2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colvaln2')
BEGIN
    CREATE TABLE [colvaln2] (
     [COLNAM] NVARCHAR(30),
 [VALN2] INT,
 [VN2DESCR] NVARCHAR(100)
    );
END
GO


-- Creating table for ORGANIZOUTLIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organizoutlin')
BEGIN
    CREATE TABLE [organizoutlin] (
     [ORDFACTOR] NVARCHAR(9),
 [OODESCR] NVARCHAR(103),
 [TOPICNUM] INT,
 [COLNAM] NVARCHAR(10),
 [FILNAM] NVARCHAR(20),
 [TOPVALN] INT,
 [TOPVALC] NVARCHAR(26),
 [OONUM] BIGINT,
 [OODESCR2] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for codpoloutlin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpoloutlin')
BEGIN
    CREATE TABLE [codpoloutlin] (
     [CORD] NVARCHAR(9),
 [LEV] INT,
 [HCODPOLNUM] INT,
 [CODPOLNUM] INT,
 [POLDESCR] NVARCHAR(100),
 [SQLNUM] INT,
 [INTO] NVARCHAR(50),
 [VALIDATE] NVARCHAR(1),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for term.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'term')
BEGIN
    CREATE TABLE [term] (
     [TID] INT,
 [INTID] NVARCHAR(1),
 [TERM] NVARCHAR(60),
 [IMPORT] INT,
 [COMMENT] NVARCHAR(MAX),
 [TERMTYP] NVARCHAR(1),
 [CC] INT,
 [TDATE] DATE,
 [SYNONYM] NVARCHAR(60),
 [ROWORD3] INT
    );
END
GO


-- Creating table for strucgap.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'strucgap')
BEGIN
    CREATE TABLE [strucgap] (
     [SRECNUM] INT,
 [ORECNUM2] INT,
 [SEGTYP] NVARCHAR(1),
 [SEGNUM] INT,
 [SUBSHEAD] INT,
 [SEGJUST] INT
    );
END
GO


-- Creating table for vmslextyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vmslextyp')
BEGIN
    CREATE TABLE [vmslextyp] (
     [VMSLEXTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [VSSLEXTYP] NVARCHAR(7),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for repset.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'repset')
BEGIN
    CREATE TABLE [repset] (
     [REPSET] NVARCHAR(5),
 [REPSETTYP] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [DESCR] NVARCHAR(80),
 [LXDTRMTYP] INT,
 [REPSETSQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for LEXART.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexart')
BEGIN
    CREATE TABLE [lexart] (
     [LEXART] NVARCHAR(4),
 [LADESCR] NVARCHAR(40),
 [GEND] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [MWORD] NVARCHAR(26),
 [ROWORD] INT
    );
END
GO


-- Creating table for classes.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'classes')
BEGIN
    CREATE TABLE [classes] (
     [CLASSES] NVARCHAR(8),
 [ROWORD] INT
    );
END
GO


-- Creating table for CNSTPREPORT2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpreport2')
BEGIN
    CREATE TABLE [cnstpreport2] (
     [REPORT] NVARCHAR(5),
 [CNSTNUM] INT,
 [CNSTPART] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1CNSTP] INT,
 [PRK1CNSTR2] INT
    );
END
GO


-- Creating table for uk1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uk1')
BEGIN
    CREATE TABLE [uk1] (
     [FILNAM] NVARCHAR(30),
 [UKNUM] INT,
 [COLNAM] NVARCHAR(30),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [UKWHERE] NVARCHAR(100),
 [UKTYP] NVARCHAR(1),
 [UKCOLS] NVARCHAR(70),
 [SQLNUM] INT
    );
END
GO


-- Creating table for lxsuffix.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxsuffix')
BEGIN
    CREATE TABLE [lxsuffix] (
     [LXSUFFIX] NVARCHAR(4)
    );
END
GO


-- Creating table for pkaigrp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pkaigrp')
BEGIN
    CREATE TABLE [pkaigrp] (
     [SENP] INT,
 [HDPTR] INT,
 [KAIREP] NVARCHAR(5),
 [HDPTR2] INT,
 [CNT] BIGINT,
 [SUBGRPS] BIGINT,
 [PKAIGRPTYP] NVARCHAR(1),
 [UK1PKG] INT
    );
END
GO


-- Creating table for dterm.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dterm')
BEGIN
    CREATE TABLE [dterm] (
     [DTERM] NVARCHAR(60),
 [DEFINITION] NVARCHAR(MAX),
 [REVDATE] DATE,
 [REVTYP] NVARCHAR(4),
 [DTID] INT,
 [CC] INT,
 [TERMTYP] NVARCHAR(1),
 [IMPORT] INT
    );
END
GO


-- Creating table for EBOOKIDEA.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ebookidea')
BEGIN
    CREATE TABLE [ebookidea] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1EBOOK] INT
    );
END
GO


-- Creating table for COL5NAMN1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'col5namn1')
BEGIN
    CREATE TABLE [col5namn1] (
     [COL5NAMN1] NVARCHAR(10),
 [LONGNAM] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for BKCHAP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bkchap')
BEGIN
    CREATE TABLE [bkchap] (
     [BK] INT,
 [BKCHAP] NVARCHAR(4),
 [ROWORD3] INT
    );
END
GO


-- Creating table for constpgntnum.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'constpgntnum')
BEGIN
    CREATE TABLE [constpgntnum] (
     [CONST] INT,
 [CONSTGRP] INT,
 [CONSTP] INT,
 [GNTNUM] INT,
 [PRK1CONST] INT
    );
END
GO


-- Creating table for cnstmast.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstmast')
BEGIN
    CREATE TABLE [cnstmast] (
     [CNSTNUM] INT,
 [CNSTRULE1] INT,
 [DESCR] NVARCHAR(80),
 [CNSTKAIGRP] BIT,
 [ELLIPTCNST] BIT,
 [PARTCNT] INT,
 [COMMENT] NVARCHAR(MAX),
 [COMMENTO] NVARCHAR(MAX),
 [CNSTTYP] NVARCHAR(1),
 [LEADPRT] NVARCHAR(1),
 [REGENPRG] NVARCHAR(MAX),
 [KAIGRPFULL] NVARCHAR(1),
 [CNSTTYPK] NVARCHAR(1),
 [CNSTTRIGRS] NVARCHAR(MAX),
 [CNSTPRIOR] INT,
 [PERCMPLREQ] NVARCHAR(1),
 [NEGREDO] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [CNSTFTHRU] INT,
 [CNSTNORD] INT
    );
END
GO


-- Creating table for gvd.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gvd')
BEGIN
    CREATE TABLE [gvd] (
     [GVD] INT,
 [GREL] NVARCHAR(5),
 [VERBTYPE] NVARCHAR(1),
 [DISCLEM] BIT,
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for wstat.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wstat')
BEGIN
    CREATE TABLE [wstat] (
     [WSTATNUM] INT,
 [WSTAT] NVARCHAR(100)
    );
END
GO


-- Creating table for issues.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'issues')
BEGIN
    CREATE TABLE [issues] (
     [RECNUM] INT,
 [ISSUE] NVARCHAR(80),
 [VERSE] NVARCHAR(8),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for mslxdecl_mlxdecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mslxdecl_mlxdecl')
BEGIN
    CREATE TABLE [mslxdecl_mlxdecl] (
     [MSLXDECL] NVARCHAR(2),
 [MLXDECL] NVARCHAR(2),
 [CNT] BIGINT,
 [MLEMCNT] INT,
 [UK1MSLXMLX] INT,
 [AMBIG2] NVARCHAR(1)
    );
END
GO


-- Creating table for roword.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'roword')
BEGIN
    CREATE TABLE [roword] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX),
 [COMMENT2] NVARCHAR(MAX),
 [UKNUM] INT,
 [ROCHAIN] INT,
 [ROLINK] INT,
 [DISTRIBTYP] NVARCHAR(1),
 [DENS] BIT
    );
END
GO


-- Creating table for prepform.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prepform')
BEGIN
    CREATE TABLE [prepform] (
     [PREF] NVARCHAR(12),
 [STEMINIT] NVARCHAR(1),
 [PREPINIT] NVARCHAR(10),
 [SPREP] NVARCHAR(4),
 [PREFTYP] NVARCHAR(1),
 [PREFIX] NVARCHAR(12),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for fcolnam.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcolnam')
BEGIN
    CREATE TABLE [fcolnam] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [VVTYPE] NVARCHAR(1),
 [ACOLTYPE] NVARCHAR(1),
 [FCKEYTYP] NVARCHAR(1),
 [FKTYP] NVARCHAR(1),
 [DELSTAT] NVARCHAR(1),
 [COLORIG] NVARCHAR(1),
 [CCF] INT,
 [AUTOPOPULA] NVARCHAR(20),
 [VALIDATPRG] NVARCHAR(20),
 [COMMENT] NVARCHAR(MAX),
 [EMPTYVAL] NVARCHAR(1),
 [FCOLNUM] INT,
 [FILUK] NVARCHAR(1),
 [INHERTYP] NVARCHAR(1),
 [EMPTYNAME] NVARCHAR(50)
    );
END
GO


-- Creating table for cnstn0.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstn0')
BEGIN
    CREATE TABLE [cnstn0] (
     [CNSTN0] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for claurep.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'claurep')
BEGIN
    CREATE TABLE [claurep] (
     [CLAUREP] NVARCHAR(6),
 [DESCR] NVARCHAR(80),
 [CLAUSTYP] NVARCHAR(5),
 [REPORT] NVARCHAR(5),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for prepelide.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prepelide')
BEGIN
    CREATE TABLE [prepelide] (
     [PREP] NVARCHAR(4),
 [PREPV] NVARCHAR(4),
 [PREPH] NVARCHAR(4),
 [PREPK] NVARCHAR(4),
 [PREPT] NVARCHAR(4),
 [PREPP] NVARCHAR(4),
 [PREPL] NVARCHAR(4),
 [PREPS] NVARCHAR(4)
    );
END
GO


-- Creating table for cnstnen.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstnen')
BEGIN
    CREATE TABLE [cnstnen] (
     [CNSTNENTYP] NVARCHAR(1),
 [CNSTNP] INT,
 [CNSTGRP] INT,
 [GNTNUM] INT,
 [EGNTNUM] INT,
 [CNSTNENDIS] NVARCHAR(1),
 [IFTYP] NVARCHAR(1),
 [NEGMORUL] NVARCHAR(1),
 [PERIODCMPL] NVARCHAR(1),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for clitic.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clitic')
BEGIN
    CREATE TABLE [clitic] (
     [IACCTYP] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [MLEMMA] NVARCHAR(26),
 [LSTWORD] NVARCHAR(26),
 [CLITIC] NVARCHAR(26),
 [CACCTYP] NVARCHAR(1),
 [ACCENT] NVARCHAR(1),
 [ROWORD3] INT
    );
END
GO


-- Creating table for CASEDERNUM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'casedernum')
BEGIN
    CREATE TABLE [casedernum] (
     [CASEDERNUM] INT,
 [CASEDESCR] NVARCHAR(100),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [PCT] INT
    );
END
GO


-- Creating table for accinfltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accinfltyp')
BEGIN
    CREATE TABLE [accinfltyp] (
     [ACCINFLTYP] INT,
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT
    );
END
GO


-- Creating table for pparthdwd.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pparthdwd')
BEGIN
    CREATE TABLE [pparthdwd] (
     [PPARTHDWD] NVARCHAR(20),
 [PPART] NVARCHAR(1),
 [SSMPL] NVARCHAR(20),
 [CJUG] NVARCHAR(1),
 [LEMPROFIL] NVARCHAR(23),
 [LXPREFIX] NVARCHAR(12),
 [PTRUNK] NVARCHAR(22),
 [VSLEMMA] NVARCHAR(20),
 [VSLEMMAVAR] NVARCHAR(1),
 [TYP13LX] NVARCHAR(3),
 [TYP13] NVARCHAR(3),
 [SECPTRUNK] NVARCHAR(1),
 [SECJUG] NVARCHAR(1),
 [LXCJUG] NVARCHAR(3),
 [MSLEMMA] NVARCHAR(20),
 [MSACC] NVARCHAR(2),
 [MLEMMA] NVARCHAR(23),
 [MSART] NVARCHAR(2),
 [LEXART] NVARCHAR(2),
 [PPACC] NVARCHAR(2),
 [PPSMPL] NVARCHAR(20),
 [PPSACC] NVARCHAR(2)
    );
END
GO


-- Creating table for subsartm.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subsartm')
BEGIN
    CREATE TABLE [subsartm] (
     [SUBSARTM] NVARCHAR(1),
 [SUBSARTMEN] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT
    );
END
GO


-- Creating table for PREFIXES.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prefixes')
BEGIN
    CREATE TABLE [prefixes] (
     [LXPREFIX] NVARCHAR(12),
 [PREFIX] NVARCHAR(18),
 [SLXPREFIX] NVARCHAR(12),
 [COMMENT] NVARCHAR(MAX),
 [PREFEXCEP] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1PREFX] INT
    );
END
GO


-- Creating table for unitsect.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'unitsect')
BEGIN
    CREATE TABLE [unitsect] (
     [UNIT] INT,
 [SECT] INT,
 [UNITSECT] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for pconjunct.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pconjunct')
BEGIN
    CREATE TABLE [pconjunct] (
     [SENP] INT,
 [HDPTR] INT,
 [KAIREP] NVARCHAR(5),
 [HDPTR2] INT,
 [KAIGRP] INT,
 [GNTNUM] INT,
 [ROWORD7] INT,
 [UK1PKG] INT
    );
END
GO


-- Creating table for phras2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'phras2')
BEGIN
    CREATE TABLE [phras2] (
     [PHRAS2] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [RCLASS] NVARCHAR(12),
 [SCLASS] NVARCHAR(12),
 [DFUNC] NVARCHAR(1),
 [INF] NVARCHAR(1),
 [SCLAUSTYP] NVARCHAR(5),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for rel2fields.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rel2fields')
BEGIN
    CREATE TABLE [rel2fields] (
     [REL2] INT,
 [COLNAM] NVARCHAR(30),
 [REL2VALD] NVARCHAR(1),
 [REL2VALH] NVARCHAR(1)
    );
END
GO


-- Creating table for systm.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systm')
BEGIN
    CREATE TABLE [systm] (
     [SYSTM] NVARCHAR(20),
 [COMMENT] NVARCHAR(MAX),
 [RUNFLOW] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ORGANIZN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organizn')
BEGIN
    CREATE TABLE [organizn] (
     [TOPICNUM] INT,
 [COLNAM] NVARCHAR(10),
 [OVERNUM] INT,
 [SQLNUM] INT,
 [VIEWID] INT,
 [PRK1ORGNZN] INT
    );
END
GO


-- Creating table for ACCCSECT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acccsect')
BEGIN
    CREATE TABLE [acccsect] (
     [ACCCSECT] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [INFLCNT] BIGINT,
 [INFLPCT] DECIMAL(4,1),
 [GNTCNT] BIGINT,
 [GNTPCT] DECIMAL(4,1),
 [ACCCSECTQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for tenses.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tenses')
BEGIN
    CREATE TABLE [tenses] (
     [TENSES] NVARCHAR(6),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for kernels.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kernels')
BEGIN
    CREATE TABLE [kernels] (
     [KGNTNUM] INT,
 [KERNEL] NVARCHAR(MAX),
 [BKCHAPVERS] NVARCHAR(7)
    );
END
GO


-- Creating table for rootnum.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rootnum')
BEGIN
    CREATE TABLE [rootnum] (
     [ROOTNUM] INT,
 [ROOT] NVARCHAR(22)
    );
END
GO


-- Creating table for cursr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cursr')
BEGIN
    CREATE TABLE [cursr] (
     [CURSRNAM] NVARCHAR(40),
 [CURSR] NVARCHAR(MAX),
 [DESCR] NVARCHAR(40),
 [COMMENT] NVARCHAR(MAX),
 [FIRSTDATE] DATE
    );
END
GO


-- Creating table for oopath.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'oopath')
BEGIN
    CREATE TABLE [oopath] (
     [OOPATHNUM] INT,
 [OOPATH] NVARCHAR(100)
    );
END
GO


-- Creating table for lemlem.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemlem')
BEGIN
    CREATE TABLE [lemlem] (
     [LEMH] NVARCHAR(23),
 [LEMD] NVARCHAR(23),
 [CLASSD] NVARCHAR(1),
 [CASED] NVARCHAR(1),
 [REPORT] NVARCHAR(5),
 [REPORT2] NVARCHAR(5),
 [LLTYP] NVARCHAR(1),
 [LLCODE] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for MAINTUK1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'maintuk1')
BEGIN
    CREATE TABLE [maintuk1] (
     [UK1COLNAM] NVARCHAR(10),
 [UK1SQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [UKORD] NVARCHAR(MAX),
 [UKINDX] NVARCHAR(MAX),
 [UKNUM] INT
    );
END
GO


-- Creating table for ASMTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asmtyp')
BEGIN
    CREATE TABLE [asmtyp] (
     [ASMTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ACDFUNC] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for label.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'label')
BEGIN
    CREATE TABLE [label] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [FCOLNUM] INT,
 [LABELSQL] NVARCHAR(MAX),
 [LABEL] INT
    );
END
GO


-- Creating table for syntxovervw.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxovervw')
BEGIN
    CREATE TABLE [syntxovervw] (
     [OVERNUM] INT,
 [TOPIC] NVARCHAR(120),
 [COMMENT] NVARCHAR(MAX),
 [CC] INT
    );
END
GO


-- Creating table for dproto_supplet.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dproto_supplet')
BEGIN
    CREATE TABLE [dproto_supplet] (
     [DPROTO] NVARCHAR(20),
 [LEXART] NVARCHAR(2)
    );
END
GO


-- Creating table for files.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'files')
BEGIN
    CREATE TABLE [files] (
     [FILENAME] NVARCHAR(30),
 [CURDATE] DATE,
 [COMMENT] NVARCHAR(MAX),
 [EXT] NVARCHAR(3),
 [SYSTM] NVARCHAR(20),
 [FILNAM] NVARCHAR(20),
 [DELSTAT] NVARCHAR(1)
    );
END
GO


-- Creating table for GC2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gc2')
BEGIN
    CREATE TABLE [gc2] (
     [BK] INT,
 [SEN3] INT,
 [CLAU] INT,
 [WD] INT,
 [BKCHAPVERS] NVARCHAR(7),
 [TYP] NVARCHAR(1),
 [TYP2] NVARCHAR(1),
 [WORD] NVARCHAR(20),
 [LEMMA1] NVARCHAR(26),
 [GRAMCLAS1] NVARCHAR(1),
 [GMORPHTAG] NVARCHAR(8),
 [PARS71] NVARCHAR(7),
 [SEQ] INT,
 [LONGBRAC] NVARCHAR(1),
 [WDPUNCNUMO] INT,
 [SEQ1] INT,
 [QTYP] NVARCHAR(1),
 [SEQ2] INT,
 [SEQI] NVARCHAR(1),
 [SEQG] NVARCHAR(1),
 [SEQA] INT,
 [FGACC1] NVARCHAR(1),
 [BREATHER] NVARCHAR(1),
 [GCACC] NVARCHAR(1),
 [GCACCPOS] NVARCHAR(1),
 [ISUBPOS] NVARCHAR(1),
 [CAP] NVARCHAR(1),
 [GCELISION] NVARCHAR(1),
 [DIAERPOS] NVARCHAR(1),
 [GCACCPOS2] NVARCHAR(1),
 [ISUBPOS2] NVARCHAR(1),
 [PRONTYP1] NVARCHAR(1),
 [PRONTYP2] NVARCHAR(1),
 [UK1DIAC] INT
    );
END
GO


-- Creating table for ccfcc.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ccfcc')
BEGIN
    CREATE TABLE [ccfcc] (
     [CCF] INT,
 [CC] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for cnstnp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstnp')
BEGIN
    CREATE TABLE [cnstnp] (
     [CNSTN] INT,
 [CNSTNP] INT,
 [CNSTNPSQL] NVARCHAR(MAX),
 [DESCR] NVARCHAR(80),
 [REVNEG] BIT,
 [NEGALLSOM] NVARCHAR(1),
 [NEGMODET] NVARCHAR(1),
 [CNSTKAI] NVARCHAR(1),
 [CNSTNLEADP] BIT,
 [EINEG] BIT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT
    );
END
GO


-- Creating table for slemprofil.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'slemprofil')
BEGIN
    CREATE TABLE [slemprofil] (
     [SLEMPROFIL] NVARCHAR(23)
    );
END
GO


-- Creating table for lxprefixm2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxprefixm2')
BEGIN
    CREATE TABLE [lxprefixm2] (
     [LXPREFIX] NVARCHAR(12),
 [SLXPREFIX] NVARCHAR(12),
 [LXPREFIXM2] INT
    );
END
GO


-- Creating table for aphtyp1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphtyp1')
BEGIN
    CREATE TABLE [aphtyp1] (
     [APHTYP1] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for dbfcol.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dbfcol')
BEGIN
    CREATE TABLE [dbfcol] (
     [FILNAME] NVARCHAR(30),
 [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [COLTYP] NVARCHAR(1),
 [COLWID] INT,
 [FILDATE] DATE,
 [FILNUM] INT,
 [COLNUM] INT,
 [RECNUM] INT,
 [SYSTM] NVARCHAR(20)
    );
END
GO


-- Creating table for gnt.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gnt')
BEGIN
    CREATE TABLE [gnt] (
     [BKCHAPVERS] NVARCHAR(7),
 [WORD] NVARCHAR(20),
 [LEMMA] NVARCHAR(26),
 [CLASS] NVARCHAR(1),
 [GNTNUM] INT,
 [HDPTR] INT,
 [REPORT] NVARCHAR(5),
 [GREL] NVARCHAR(5),
 [CLAUSTYP] NVARCHAR(5),
 [FRAGMENT] NVARCHAR(1),
 [SEMFUNC] NVARCHAR(5),
 [ARGUM] NVARCHAR(1),
 [MCLAUFTYP] NVARCHAR(1),
 [BK] INT,
 [SENP] INT,
 [PERIOD] INT,
 [KAIGRP] INT,
 [DISTLHD] NVARCHAR(1),
 [DISTLDEP] NVARCHAR(1),
 [RPTR] INT,
 [SRCPTR] INT,
 [REFREL] NVARCHAR(5),
 [ANACLASS] NVARCHAR(1),
 [SRCCLASS] NVARCHAR(1),
 [OSRCCLASS] NVARCHAR(1),
 [OSRCPTR] INT,
 [OSRC] NVARCHAR(26),
 [DEREL] NVARCHAR(5),
 [DREL] NVARCHAR(5),
 [DSRC] NVARCHAR(26),
 [EPTR] INT,
 [EREL] NVARCHAR(5),
 [ESRC] NVARCHAR(26),
 [EMOS] INT,
 [EREF] NVARCHAR(1),
 [ISRC] NVARCHAR(26),
 [REFADV] INT,
 [OCTHANPTR] INT,
 [AUTOPT] NVARCHAR(3),
 [EQPTR] INT,
 [QNOT] NVARCHAR(1),
 [EQPTR2] INT,
 [IPERS] NVARCHAR(10),
 [IPERSALT] NVARCHAR(15),
 [PREDTYP2] INT,
 [CHIEFPD] INT,
 [ELLIPS] NVARCHAR(1),
 [POINT2] INT,
 [POINT3] INT,
 [ELJUST] NVARCHAR(5),
 [SEQ] INT,
 [LONGBRAC] NVARCHAR(1),
 [RN] INT,
 [GNTNUM2] INT,
 [GNTNUM3] INT,
 [TRANSFORM] NVARCHAR(1),
 [BCVERSWDRN] INT,
 [TGNTNUM] INT,
 [OGNTNUM] INT,
 [GEND] NVARCHAR(1),
 [GENDEXCEP] NVARCHAR(1),
 [GENDEXCEPO] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [NUMBEXCEP] NVARCHAR(1),
 [NUMBEXCEPO] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [CASEDER] NVARCHAR(1),
 [CASEDERNUM] INT,
 [CASEXCEP] NVARCHAR(1),
 [CASEDRCTYP] NVARCHAR(1),
 [CASEGOV] NVARCHAR(1),
 [PERS] NVARCHAR(1),
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [TV] NVARCHAR(2),
 [MOOD] NVARCHAR(1),
 [PARS7] NVARCHAR(7),
 [TRUEPASS] NVARCHAR(1),
 [LXCLASS] NVARCHAR(1),
 [LXCAT] NVARCHAR(1),
 [HCLASS] NVARCHAR(1),
 [HLXCAT] NVARCHAR(1),
 [NEGMO] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [FPAIR] NVARCHAR(2),
 [ACFPAIR] NVARCHAR(2),
 [DHCFUNC] NVARCHAR(1),
 [NHCFUNC] NVARCHAR(1),
 [HCFUNCSET] NVARCHAR(2),
 [CONJFUNC] NVARCHAR(1),
 [APHMTYPPOS] NVARCHAR(1),
 [APHTYP] NVARCHAR(4),
 [ART] NVARCHAR(1),
 [ARTP] NVARCHAR(1),
 [ARTICULAR] INT,
 [CMPRTYP] NVARCHAR(1),
 [GUNITARYV] BIT,
 [MARKER] NVARCHAR(1),
 [MFPTR] INT,
 [PERIODCMPL] NVARCHAR(1),
 [REFCMPL] NVARCHAR(1),
 [ATTRSCALE] INT,
 [SRCPTR2] INT,
 [ATTRSJUST] NVARCHAR(1),
 [PNSJUST] NVARCHAR(1),
 [TISJUST] NVARCHAR(1),
 [MOODJUST] NVARCHAR(1),
 [LEXART] NVARCHAR(4),
 [INTERROG] NVARCHAR(1),
 [WDPUNCTSTR] INT,
 [PUNCTSTR] NVARCHAR(3),
 [MJSTRUCTYP] NVARCHAR(2),
 [STRUCTYP] NVARCHAR(5),
 [LXSTRUCTYP] NVARCHAR(5),
 [LXACFPAIR] NVARCHAR(3),
 [HUSC] NVARCHAR(2),
 [HCUSC] NVARCHAR(3),
 [DUSC] NVARCHAR(2),
 [USCPAIR] NVARCHAR(4),
 [HCONVER] NVARCHAR(1),
 [IS] INT,
 [ISCOMPON] INT,
 [UNIT] INT,
 [UNITRN] INT,
 [SECT] INT,
 [SENRN] INT,
 [COLONSEG] INT,
 [NEGSEG] INT,
 [CLUSTER] INT,
 [MVLEV] INT,
 [CLAUSLEV] INT,
 [RANK] INT,
 [SIBRN] INT,
 [KAIRN] INT,
 [SECTINIS] INT,
 [ISRN] INT,
 [MVPTR] INT,
 [MCPTR] INT,
 [UPPER] NVARCHAR(1),
 [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(4),
 [JSANINTRAN] NVARCHAR(1),
 [IACCTYP] NVARCHAR(1),
 [NTWORD] NVARCHAR(26),
 [CNSTTRIGGR] INT,
 [SEN] INT,
 [SENPQ] INT,
 [DEPCNT] INT,
 [SVCORD] NVARCHAR(4),
 [VPFCORD] NVARCHAR(6),
 [PREPPRFX] NVARCHAR(1),
 [PPTO] NVARCHAR(1),
 [PPTOEX] NVARCHAR(1),
 [REFLEX] BIT,
 [UK1LEX] INT,
 [UK1REPCC] INT,
 [UK1SSMPL] INT,
 [UK1PI] INT,
 [UK1REPSEM] INT,
 [UK1LGOVOP] INT,
 [UK1PPLA] INT,
 [UK1LRS] INT,
 [UK1HLRS] INT,
 [UK1PKG] INT,
 [UK1HLLRS] INT,
 [UK1LOPCRS] INT
    );
END
GO


-- Creating table for POLICYIDEA.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'policyidea')
BEGIN
    CREATE TABLE [policyidea] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1POLID] INT
    );
END
GO


-- Creating table for CNSTLEM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstlem')
BEGIN
    CREATE TABLE [cnstlem] (
     [CNSTNUM] INT,
 [CNSTPART] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [UK1CNSTP] INT,
 [PRK1CNSTL] INT
    );
END
GO


-- Creating table for MSCJUGPPRT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mscjugpprt')
BEGIN
    CREATE TABLE [mscjugpprt] (
     [MSCJUG] NVARCHAR(3),
 [CJUG] NVARCHAR(1),
 [CNT] BIGINT,
 [MSCJUGPPRT] NVARCHAR(4),
 [ROWORD3] INT
    );
END
GO


-- Creating table for refrel2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refrel2')
BEGIN
    CREATE TABLE [refrel2] (
     [REFREL] NVARCHAR(5),
 [DESCR] NVARCHAR(120),
 [STAGE] INT,
 [STAGE1] NVARCHAR(16),
 [SEP] NVARCHAR(1),
 [ANACLASS] NVARCHAR(1),
 [SRCCLASS] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PCTINGCVER] DECIMAL(4,1)
    );
END
GO


-- Creating table for EAN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ean')
BEGIN
    CREATE TABLE [ean] (
     [MOOD] NVARCHAR(1),
 [CLAUSTYP] NVARCHAR(5),
 [GNTNUM] INT,
 [EANGNTNUM] INT,
 [LEMMA] NVARCHAR(26),
 [SUBGNTNUM] INT,
 [ROWORD] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ihfuncpair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ihfuncpair')
BEGIN
    CREATE TABLE [ihfuncpair] (
     [IHFUNC] NVARCHAR(1),
 [IHFUNC2] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for tclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tclass')
BEGIN
    CREATE TABLE [tclass] (
     [TCLASS] NVARCHAR(1),
 [TCLASSNAME] NVARCHAR(20),
 [NOMCLASS] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for BITRANS_REPORTS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bitrans_reports')
BEGIN
    CREATE TABLE [bitrans_reports] (
     [REPORT] NVARCHAR(5),
 [BTREPORT] NVARCHAR(5),
 [CNT] BIGINT,
 [PRK1BTR] INT
    );
END
GO


-- Creating table for DIACRIT_XREF.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'diacrit_xref')
BEGIN
    CREATE TABLE [diacrit_xref] (
     [DIACRIT6] NVARCHAR(6),
 [FGACC] NVARCHAR(1),
 [GCACCPOS] NVARCHAR(1),
 [ISUBPOS] NVARCHAR(1),
 [CAP] NVARCHAR(1),
 [GCELISION] NVARCHAR(1),
 [DIAERPOS] NVARCHAR(1),
 [GCACCPOS2] NVARCHAR(1),
 [ISUBPOS2] NVARCHAR(1),
 [BREATHER] NVARCHAR(1),
 [ACCENT] NVARCHAR(1),
 [ACC1POS] INT,
 [IOTASPOS1] INT,
 [IOTASPOS2] INT,
 [UPPER] NVARCHAR(1),
 [DIERPOS] INT,
 [ACC2POS] INT,
 [ELISION] INT,
 [CNT] BIGINT,
 [UK1DIAC] INT
    );
END
GO


-- Creating table for WSTAT5.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wstat5')
BEGIN
    CREATE TABLE [wstat5] (
     [WSTATNUM] INT,
 [GNTNUM] INT,
 [PRK1WS5] INT
    );
END
GO


-- Creating table for ROOT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'root')
BEGIN
    CREATE TABLE [root] (
     [ROOT1] NVARCHAR(22),
 [ROOT] NVARCHAR(22),
 [COMMENT] NVARCHAR(MAX),
 [ROOTCMPL] BIT
    );
END
GO


-- Creating table for FCLASS10.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fclass10')
BEGIN
    CREATE TABLE [fclass10] (
     [FCLASS10] NVARCHAR(1),
 [FCLAS10NAM] NVARCHAR(20),
 [CAT] NVARCHAR(1),
 [CLCLASS8] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for newoldkaib.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'newoldkaib')
BEGIN
    CREATE TABLE [newoldkaib] (
     [REPORT] NVARCHAR(5),
 [CNT] BIGINT,
 [RESTRPTR] NVARCHAR(1),
 [REFADV] BIGINT,
 [FOREWARD] BIGINT,
 [KAIGRP] BIGINT,
 [MIN_CNSTNU] INT,
 [MAX_CNSTNU] INT,
 [MIN_RECNUM] INT,
 [MAX_RECNUM] INT,
 [CMPLSEN] INT,
 [STRCRN] INT,
 [SHARED] NVARCHAR(1)
    );
END
GO


-- Creating table for LOTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lotyp')
BEGIN
    CREATE TABLE [lotyp] (
     [LOTYP] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT
    );
END
GO


-- Creating table for justreas_xref.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'justreas_xref')
BEGIN
    CREATE TABLE [justreas_xref] (
     [JUSTREAS] INT,
 [GNTNUM] INT,
 [PRK1JUST] INT
    );
END
GO


-- Creating table for TOCFIND.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfind')
BEGIN
    CREATE TABLE [tocfind] (
     [TOCFIND] NVARCHAR(7),
 [STRING] NVARCHAR(30)
    );
END
GO


-- Creating table for lemopcaserepsem2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemopcaserepsem2')
BEGIN
    CREATE TABLE [lemopcaserepsem2] (
     [LEMMA] NVARCHAR(26),
 [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [VERBTYPE] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [CASE] NVARCHAR(1),
 [UK1LOPCRS] INT,
 [MIN_GNTNUM] INT,
 [MAX_GNTNUM] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for cnsttriggr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnsttriggr')
BEGIN
    CREATE TABLE [cnsttriggr] (
     [CNSTTRIGGR] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for cnstoutlin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstoutlin')
BEGIN
    CREATE TABLE [cnstoutlin] (
     [CNSTRDESCR] NVARCHAR(103),
 [CNSTCNT] INT,
 [NEGCNT] INT,
 [CNSTNUM] INT,
 [LEV] INT,
 [CNSTROW] INT,
 [CNSTROW2] INT,
 [ORDFACTOR] NVARCHAR(9),
 [PRK1CNSTOL] INT
    );
END
GO


-- Creating table for somegrp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'somegrp')
BEGIN
    CREATE TABLE [somegrp] (
     [SUBSARTMEN] NVARCHAR(1),
 [MENGRP] INT,
 [SOMEGRP] INT,
 [GNTNUM] INT,
 [SUBSARTM] NVARCHAR(1),
 [AOX] NVARCHAR(1),
 [MDX] NVARCHAR(1)
    );
END
GO


-- Creating table for accrull.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrull')
BEGIN
    CREATE TABLE [accrull] (
     [ACCRUL2] INT,
 [ACCRULL] INT,
 [IACCTYPDUB] NVARCHAR(2),
 [ACCENT3] NVARCHAR(1),
 [CACCTYPC] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for rel2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rel2')
BEGIN
    CREATE TABLE [rel2] (
     [REL2] INT,
 [DESCRD] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [DESCRH] NVARCHAR(80),
 [CNSTNUM] INT,
 [REGENSQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for subsyst.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subsyst')
BEGIN
    CREATE TABLE [subsyst] (
     [SUBSYST] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for stdl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stdl')
BEGIN
    CREATE TABLE [stdl] (
     [STDL] NVARCHAR(1),
 [STDM] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT
    );
END
GO


-- Creating table for tocdim.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocdim')
BEGIN
    CREATE TABLE [tocdim] (
     [TOCDIM] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for phrasename.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'phrasename')
BEGIN
    CREATE TABLE [phrasename] (
     [PHRASENAME] NVARCHAR(28),
 [PHRASECODE] NVARCHAR(7),
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for REFID.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refid')
BEGIN
    CREATE TABLE [refid] (
     [REFID] INT,
 [EXHAUSTV] NVARCHAR(1)
    );
END
GO


-- Creating table for nomen.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nomen')
BEGIN
    CREATE TABLE [nomen] (
     [LEMPROFIL] NVARCHAR(23),
 [PPT] NVARCHAR(1),
 [CLASS1] NVARCHAR(1),
 [BCLASS] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [CNT] BIGINT,
 [SCNT] BIGINT,
 [JCNT] BIGINT,
 [PNJCNT] BIGINT,
 [BCNT] BIGINT,
 [GCNT] BIGINT,
 [TYP1] NVARCHAR(20),
 [TYP2] NVARCHAR(1),
 [SUBSTPCT] INT,
 [CMPLPCT] INT,
 [GRAMCLAS1] NVARCHAR(1),
 [GRAMCLAS2] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [GEND2] NVARCHAR(1),
 [CAT1] NVARCHAR(1),
 [LEMMA] NVARCHAR(22),
 [LEXDIF] NVARCHAR(1),
 [LEMPROFIL2] NVARCHAR(23),
 [PARSHDWD] NVARCHAR(23),
 [PARSHDWD2] NVARCHAR(23),
 [NOUNADJ] NVARCHAR(1)
    );
END
GO


-- Creating table for sqlnumex.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqlnumex')
BEGIN
    CREATE TABLE [sqlnumex] (
     [SQLNUMEX] INT,
 [SQLNUM] INT,
 [JUSTREAS] INT,
 [SQLEXSQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [EXCNT] INT,
 [DETERMINED] BIT,
 [DESCR] NVARCHAR(80),
 [COLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for syntxconstr.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxconstr')
BEGIN
    CREATE TABLE [syntxconstr] (
     [PRGNUM] INT,
 [CONSTRNUM] INT,
 [CONSTRAINT] NVARCHAR(50),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for fkey1col.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkey1col')
BEGIN
    CREATE TABLE [fkey1col] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [FCOLNUM] INT,
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [FKTYP] NVARCHAR(1),
 [UK1UKCOLN] INT,
 [FORK] INT,
 [FKEY1COL] INT,
 [UK1FKR] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for stdm.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stdm')
BEGIN
    CREATE TABLE [stdm] (
     [STDM] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for structyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'structyp')
BEGIN
    CREATE TABLE [structyp] (
     [STRUCTYP] NVARCHAR(5),
 [CLASS] NVARCHAR(1),
 [LXSTRUCTYP] NVARCHAR(5),
 [MJSTRUCTYP] NVARCHAR(2),
 [CNT] BIGINT,
 [ROWORD3] INT,
 [STRUCTYPNM] NVARCHAR(110)
    );
END
GO


-- Creating table for osrc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'osrc')
BEGIN
    CREATE TABLE [osrc] (
     [OSRC] NVARCHAR(26)
    );
END
GO


-- Creating table for ROWORDIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rowordin')
BEGIN
    CREATE TABLE [rowordin] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for curmode.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'curmode')
BEGIN
    CREATE TABLE [curmode] (
     [CURMODE] INT,
 [DESCR] NVARCHAR(80),
 [ROWORD] INT
    );
END
GO


-- Creating table for clitics.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clitics')
BEGIN
    CREATE TABLE [clitics] (
     [IACCTYP] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [MLEMMA] NVARCHAR(26),
 [LSTWORD] NVARCHAR(26),
 [MWORD] NVARCHAR(26),
 [CACCTYP] NVARCHAR(1),
 [ACCTYPE] NVARCHAR(1),
 [ROWORD3] INT
    );
END
GO


-- Creating table for vvtype1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype1')
BEGIN
    CREATE TABLE [vvtype1] (
     [VVTYPE1] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for parttyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parttyp')
BEGIN
    CREATE TABLE [parttyp] (
     [PARTTYP] NVARCHAR(2),
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for DDATTRIB.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ddattrib')
BEGIN
    CREATE TABLE [ddattrib] (
     [ACCCLASS] INT,
 [ISOSYL] NVARCHAR(1),
 [ISOMORPHIC] BIT,
 [LCACCTYP] NVARCHAR(1),
 [ACCROTE] BIT,
 [SYNCOPAT] BIT,
 [PRMITV2] NVARCHAR(1),
 [CACCTYP] NVARCHAR(1),
 [EDCOMP] BIT,
 [CASE2] NVARCHAR(1),
 [ULT2] NVARCHAR(1),
 [CNT] BIGINT,
 [MAX_SYLCNT] INT,
 [ACCSYLSHFT] NVARCHAR(1)
    );
END
GO


-- Creating table for termexcep.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'termexcep')
BEGIN
    CREATE TABLE [termexcep] (
     [TERMEXCEP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [STDM] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for vvtype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtype')
BEGIN
    CREATE TABLE [vvtype] (
     [VVTYPE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [INCOLNAM] NVARCHAR(1),
 [VVPARSOURC] NVARCHAR(1),
 [CHILDNUM] NVARCHAR(1),
 [VVUK] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for negreplem.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negreplem')
BEGIN
    CREATE TABLE [negreplem] (
     [NEGTYP] NVARCHAR(1),
 [REPORT] NVARCHAR(5),
 [LEMPROFIL] NVARCHAR(23),
 [CNT] BIGINT
    );
END
GO


-- Creating table for accsect.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accsect')
BEGIN
    CREATE TABLE [accsect] (
     [ACCSECT] INT,
 [DESCR] NVARCHAR(80),
 [CACCTYPC] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for sprep.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sprep')
BEGIN
    CREATE TABLE [sprep] (
     [SPREP] NVARCHAR(4),
 [SLXPREFIX] NVARCHAR(12)
    );
END
GO


-- Creating table for vvfcoltyp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvfcoltyp2')
BEGIN
    CREATE TABLE [vvfcoltyp2] (
     [VVFCOLTYP2] NVARCHAR(3),
 [VVTYPE1] NVARCHAR(1),
 [COLTYPE2] NVARCHAR(1),
 [ACOLTYPE] NVARCHAR(1),
 [EMPTYVAL] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for svcord.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'svcord')
BEGIN
    CREATE TABLE [svcord] (
     [SVCORD] NVARCHAR(4),
 [DESCR] NVARCHAR(80),
 [SVCORD1] NVARCHAR(3),
 [CNT] BIGINT,
 [ROWORD] INT,
 [PCT] INT
    );
END
GO


-- Creating table for ELDECL_CLASSGEND.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldecl_classgend')
BEGIN
    CREATE TABLE [eldecl_classgend] (
     [ELDECL] NVARCHAR(2),
 [CLASS] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1DECLCG] INT,
 [MLXDECLGND] INT
    );
END
GO


-- Creating table for PTCSLEMMAU.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcslemmau')
BEGIN
    CREATE TABLE [ptcslemmau] (
     [PTCSLEMMA] NVARCHAR(26),
 [PTCSLEMMAU] NVARCHAR(42)
    );
END
GO


-- Creating table for CODPOLSQLNUM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpolsqlnum')
BEGIN
    CREATE TABLE [codpolsqlnum] (
     [CODPOLNUM] INT,
 [SQLNUM] INT,
 [PRK1CPOLSQ] INT,
 [COMMENT] NVARCHAR(MAX),
 [PRIMCODPOL] BIT
    );
END
GO


-- Creating table for msvstemiw.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msvstemiw')
BEGIN
    CREATE TABLE [msvstemiw] (
     [MSVSTEMIW] NVARCHAR(3),
 [ROWORD] INT,
 [DESCR] NVARCHAR(80),
 [MSVTYP] NVARCHAR(3),
 [CJUG1] NVARCHAR(10),
 [CJUG3] NVARCHAR(3),
 [MSVSTEMTPS] NVARCHAR(5),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for PROC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'proc')
BEGIN
    CREATE TABLE [proc] (
     [PROCNAME] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1PROC] INT
    );
END
GO


-- Creating table for verscnst.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verscnst')
BEGIN
    CREATE TABLE [verscnst] (
     [CNSTROW] INT,
 [BKVERS] NVARCHAR(13),
 [SENP] INT,
 [SETNUM] BIGINT,
 [DESCR] NVARCHAR(80),
 [CNSTNUM] INT
    );
END
GO


-- Creating table for RTREEHIER.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rtreehier')
BEGIN
    CREATE TABLE [rtreehier] (
     [RTREENUM] INT,
 [RTREENUM2] INT,
 [RTREEORD] NVARCHAR(1),
 [ROWORD3] INT
    );
END
GO


-- Creating table for CNSTIDEA.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstidea')
BEGIN
    CREATE TABLE [cnstidea] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1CNSTI] INT
    );
END
GO


-- Creating table for grel.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'grel')
BEGIN
    CREATE TABLE [grel] (
     [GREL] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [GREL1] NVARCHAR(5),
 [ROWORD] INT,
 [GRELSQL] NVARCHAR(MAX),
 [COMMENT2] NVARCHAR(MAX),
 [GRELINCL] NVARCHAR(MAX),
 [GRELEXCL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [INF] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [REQARTIC] BIT,
 [REQARTICP] BIT,
 [REQSARTIC] BIT,
 [REQSARTICP] BIT,
 [ORD] NVARCHAR(1)
    );
END
GO


-- Creating table for cjug_termin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cjug_termin')
BEGIN
    CREATE TABLE [cjug_termin] (
     [CJUG] NVARCHAR(1),
 [PARS7] NVARCHAR(7),
 [BTYPE] NVARCHAR(2),
 [TERMEXCEP] NVARCHAR(1),
 [TERMIN] NVARCHAR(12),
 [SUBDECL3G] NVARCHAR(2),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1CJUGT] INT,
 [UK1BTYPDCL] INT
    );
END
GO


-- Creating table for parsedinfl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'parsedinfl')
BEGIN
    CREATE TABLE [parsedinfl] (
     [MWORD] NVARCHAR(26),
 [PARS7] NVARCHAR(7),
 [MLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [STDM] NVARCHAR(1),
 [STDL] NVARCHAR(1),
 [NSTREAS] NVARCHAR(1),
 [LEMMAID] NVARCHAR(8),
 [LXCLASS] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [PREFIX] NVARCHAR(18),
 [TRUNK] NVARCHAR(22),
 [BACK] NVARCHAR(10),
 [TERMIN] NVARCHAR(12),
 [POSTCOMP] NVARCHAR(8),
 [PTRUNK] NVARCHAR(22),
 [PPART] NVARCHAR(1),
 [CJUG] NVARCHAR(1),
 [MSCJUG] NVARCHAR(3),
 [MSVSTEMIW] NVARCHAR(3),
 [PSTEM1] NVARCHAR(1),
 [PSTEM3] NVARCHAR(1),
 [CAP1] NVARCHAR(1),
 [PRESAORDIF] NVARCHAR(2),
 [NOAORJUST] NVARCHAR(1),
 [REDUPLIC] NVARCHAR(1),
 [STEMLEN] NVARCHAR(1),
 [VSSUFFIX] NVARCHAR(1),
 [PPSTEMTYP] NVARCHAR(1),
 [MSVSTEMTYP] NVARCHAR(1),
 [SECAOR6] NVARCHAR(1),
 [ABLAUT] NVARCHAR(1),
 [SECPERF4] NVARCHAR(1),
 [IE456NELID] NVARCHAR(1),
 [DECL] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [SUBDECL3G] NVARCHAR(2),
 [SUBDECL3GP] NVARCHAR(2),
 [MLXDECL] NVARCHAR(2),
 [MSLXDECL] NVARCHAR(2),
 [AUG] NVARCHAR(1),
 [AUG1] NVARCHAR(5),
 [AUG2] NVARCHAR(7),
 [SECAUG] NVARCHAR(1),
 [AUGEXCEP] NVARCHAR(1),
 [TRUNKEXCEP] NVARCHAR(1),
 [BACKDOMAIN] NVARCHAR(1),
 [BTYPE] NVARCHAR(2),
 [BTYPE2] NVARCHAR(4),
 [BACKEXCEP] NVARCHAR(1),
 [TERMEXCEP] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [MSLEMMA] NVARCHAR(26),
 [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(4),
 [SSLXCLASS] NVARCHAR(1),
 [MSTWORD] NVARCHAR(26),
 [LSTWORD] NVARCHAR(26),
 [PPMLEMMA] NVARCHAR(26),
 [PPMSLEMMA] NVARCHAR(26),
 [PTCMLEMMA] NVARCHAR(26),
 [PTCMSLEMMA] NVARCHAR(26),
 [LXPREFIX] NVARCHAR(12),
 [LXSUFFIX] NVARCHAR(4),
 [MSMPLXONLY] NVARCHAR(1),
 [SMPLXONLY] NVARCHAR(1),
 [AMBIGLEX] NVARCHAR(1),
 [SUBSTGEND] NVARCHAR(1),
 [FOREIGN] NVARCHAR(1),
 [ROOT1] NVARCHAR(22),
 [ROOT] NVARCHAR(22),
 [ROOT2] NVARCHAR(22),
 [SROOTNUM] INT,
 [SROOTNUM2] INT,
 [UK1PI] INT,
 [UK1LEX] INT,
 [UK1MLEX] INT,
 [UK1MSMPL] INT,
 [UK1SSMPL] INT,
 [UK1PPSMPL] INT,
 [UK1PPSUB] INT,
 [UK1PTCSMPL] INT,
 [UK1AUGT] INT,
 [UK1BTYPDCL] INT,
 [UK1CJUGT] INT,
 [UK1MSCJUGT] INT,
 [UK1SUBDT] INT,
 [SUBDECL3GN] NVARCHAR(3),
 [SUBDECL3GT] NVARCHAR(6),
 [SUBDECLCG] NVARCHAR(4),
 [BTERMINDET] NVARCHAR(8),
 [MSCJUGPPRT] NVARCHAR(4),
 [UK1PTC] INT,
 [UK1AUG] INT,
 [UK1LEXV] INT,
 [UK1MSLXMLX] INT,
 [PARSCLASS] NVARCHAR(1),
 [PPVSTEM] NVARCHAR(22),
 [IACCTYP] NVARCHAR(1),
 [ACCCLASS] INT,
 [PRMITV] NVARCHAR(1),
 [SYNCOPAT] BIT,
 [ACCROTE] BIT,
 [CLS] NVARCHAR(11),
 [RECES] BIT,
 [SYLWORD] NVARCHAR(30),
 [PARSORD] NVARCHAR(8),
 [DBTYPE] NVARCHAR(2),
 [MSTRUNK] NVARCHAR(22),
 [PTCDOMAIN] NVARCHAR(3),
 [LSTCNT] BIGINT,
 [MSTCNT] BIGINT,
 [CNT] BIGINT,
 [CNTO] BIGINT,
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [TV] NVARCHAR(2),
 [MOOD] NVARCHAR(1),
 [PERS] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [MVOIC] NVARCHAR(1),
 [MGEND] NVARCHAR(1),
 [MCASE] NVARCHAR(1),
 [PCASE] NVARCHAR(1),
 [LEMML] NVARCHAR(1),
 [MLEMML] NVARCHAR(1),
 [PPLEMML] NVARCHAR(1),
 [PTCLEMML] NVARCHAR(1),
 [SSLEMML] NVARCHAR(1),
 [MSLEMML] NVARCHAR(1),
 [PPSLEMML] NVARCHAR(1),
 [PTCSLEMML] NVARCHAR(1)
    );
END
GO


-- Creating table for PREDPOS_LEM_ADJTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'predpos_lem_adjtyp')
BEGIN
    CREATE TABLE [predpos_lem_adjtyp] (
     [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [ADJTYP] NVARCHAR(1),
 [UK1LEX] INT,
 [CNT] BIGINT,
 [UK1PPLA] INT
    );
END
GO


-- Creating table for mlxdecl_termin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl_termin')
BEGIN
    CREATE TABLE [mlxdecl_termin] (
     [MLXDECL] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [TERMIN] NVARCHAR(12),
 [SUBDECL] NVARCHAR(2),
 [CNT] BIGINT,
 [PCT] INT,
 [MLXDECLGND] NVARCHAR(3),
 [MLXDECLT] NVARCHAR(5),
 [UK1SUBDT] INT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for ancconcat.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ancconcat')
BEGIN
    CREATE TABLE [ancconcat] (
     [DESFILNAM] NVARCHAR(20),
 [ANCFILNAM] NVARCHAR(20),
 [ANCLIN] INT,
 [ANCLIN2] INT,
 [GENS] INT,
 [FILNAM] NVARCHAR(20),
 [ANCCONCAT] INT
    );
END
GO


-- Creating table for decl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'decl')
BEGIN
    CREATE TABLE [decl] (
     [DECL] NVARCHAR(1),
 [DDESCR] NVARCHAR(100),
 [CNT] BIGINT,
 [CNT_MLEMMA] INT,
 [ROWORD] INT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for syntxprgs.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxprgs')
BEGIN
    CREATE TABLE [syntxprgs] (
     [PRGNUM] INT,
 [DESCR] NVARCHAR(80),
 [MUSTRUN] INT,
 [LASTRUN] DATE,
 [RERUNDAYS] INT,
 [RUNPRG] NVARCHAR(12)
    );
END
GO


-- Creating table for prepcase.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prepcase')
BEGIN
    CREATE TABLE [prepcase] (
     [LEMPROFIL] NVARCHAR(23),
 [CASE] NVARCHAR(1),
 [COMPL] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for ehfuncderiv.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ehfuncderiv')
BEGIN
    CREATE TABLE [ehfuncderiv] (
     [LXCAT] NVARCHAR(1),
 [ADFUNC] NVARCHAR(1),
 [BDFUNC] NVARCHAR(1),
 [EHFUNC] NVARCHAR(1),
 [HFUNCPOL] INT,
 [CNT] BIGINT,
 [MATCHED] NVARCHAR(1),
 [HFUNCSET] INT,
 [NHFUNCSET] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for mlxdeclback.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdeclback')
BEGIN
    CREATE TABLE [mlxdeclback] (
     [MLXDECL] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [BTYPE] NVARCHAR(2),
 [BACKDOMAIN] NVARCHAR(1),
 [BACK] NVARCHAR(10),
 [BACKEXCEP] NVARCHAR(1)
    );
END
GO


-- Creating table for mlexeme.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlexeme')
BEGIN
    CREATE TABLE [mlexeme] (
     [MSLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [MLEMMA] NVARCHAR(26),
 [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [MLXDECL] NVARCHAR(2),
 [MSMPLXONLY] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1MLEX] INT,
 [UK1LEX] INT,
 [UK1MSMPL] INT,
 [UK1PI] INT,
 [UK1BTYPDCL] INT
    );
END
GO


-- Creating table for exweed.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exweed')
BEGIN
    CREATE TABLE [exweed] (
     [SQLNUM] INT,
 [GNTNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [EXRUL] INT,
 [UK1EXAP] INT
    );
END
GO


-- Creating table for mv2neg.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mv2neg')
BEGIN
    CREATE TABLE [mv2neg] (
     [MV2NEG] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [REGENSQL] NVARCHAR(MAX),
 [MV2NEGORD] INT,
 [SQLNUM] INT
    );
END
GO


-- Creating table for tocmenu.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocmenu')
BEGIN
    CREATE TABLE [tocmenu] (
     [TOCMENU] NVARCHAR(MAX),
 [TOCMENUNUM] INT
    );
END
GO


-- Creating table for colvalcx.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colvalcx')
BEGIN
    CREATE TABLE [colvalcx] (
     [COLNAM] NVARCHAR(30),
 [VALCX] NVARCHAR(10),
 [VCXDESCR] NVARCHAR(100)
    );
END
GO


-- Creating table for exunaphits.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exunaphits')
BEGIN
    CREATE TABLE [exunaphits] (
     [SQLNUM] INT,
 [RECNUM] INT,
 [EXCOD] NVARCHAR(1)
    );
END
GO


-- Creating table for subdecl3g_classgend.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g_classgend')
BEGIN
    CREATE TABLE [subdecl3g_classgend] (
     [SUBDECL3G] NVARCHAR(2),
 [CLASS] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [SUBDECLCG] NVARCHAR(4),
 [SUBDECL3GN] NVARCHAR(3),
 [ROWORD3] INT
    );
END
GO


-- Creating table for mdecl_eldecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mdecl_eldecl')
BEGIN
    CREATE TABLE [mdecl_eldecl] (
     [MDECL] NVARCHAR(2),
 [ELDECL] NVARCHAR(2),
 [CNT] BIGINT,
 [UK1EMDECL] INT
    );
END
GO


-- Creating table for SCRALTKEYS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scraltkeys')
BEGIN
    CREATE TABLE [scraltkeys] (
     [COMMENT] NVARCHAR(MAX),
 [SCRNUM] INT
    );
END
GO


-- Creating table for fgacc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fgacc')
BEGIN
    CREATE TABLE [fgacc] (
     [FGACC] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for inheritcol4.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol4')
BEGIN
    CREATE TABLE [inheritcol4] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [FKEY1COL] INT,
 [FK2] NVARCHAR(10),
 [PFILNAM2] NVARCHAR(20),
 [PUK2] NVARCHAR(10),
 [FK3] NVARCHAR(10),
 [PFILNAM3] NVARCHAR(20),
 [PUK3] NVARCHAR(10),
 [PCOLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for reportccdd.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportccdd')
BEGIN
    CREATE TABLE [reportccdd] (
     [ACLASS] NVARCHAR(1),
 [ADFUNC] NVARCHAR(1),
 [BCLASS] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [REPORT] NVARCHAR(5),
 [ACFPAIR] NVARCHAR(2),
 [EHFUNC] NVARCHAR(1),
 [UK1REPCD] INT,
 [UK1REPCC] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for SCLAUSTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sclaustyp')
BEGIN
    CREATE TABLE [sclaustyp] (
     [SCLAUSTYP] NVARCHAR(5),
 [CLASS] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for VIEW.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'view')
BEGIN
    CREATE TABLE [view] (
     [VIEW] NVARCHAR(80),
 [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX),
 [COMMENT2] NVARCHAR(MAX),
 [VIEWID] INT,
 [FCNUM] INT,
 [DISTRIBTYP] NVARCHAR(1),
 [IMPORT] INT,
 [CNT] BIGINT,
 [VIEWSCOPE] NVARCHAR(1),
 [VIEWUK] NVARCHAR(MAX),
 [OBSOLESC] BIT
    );
END
GO


-- Creating table for qstructyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qstructyp')
BEGIN
    CREATE TABLE [qstructyp] (
     [QSTRUCTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [MCLAUFTYP] NVARCHAR(1),
 [REPORT] NVARCHAR(5),
 [FRAGMENT] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for justreas.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'justreas')
BEGIN
    CREATE TABLE [justreas] (
     [JUSTTYP] INT,
 [JUSTREAS] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [DETERMINED] BIT,
 [CNT] BIGINT,
 [JUSTSQL] NVARCHAR(MAX),
 [SQLNUM] INT
    );
END
GO


-- Creating table for mscjug_termin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mscjug_termin')
BEGIN
    CREATE TABLE [mscjug_termin] (
     [MSCJUG] NVARCHAR(3),
 [PARS7] NVARCHAR(7),
 [CJUG] NVARCHAR(1),
 [BACK] NVARCHAR(10),
 [TERMIN] NVARCHAR(12),
 [TERMEXCEP] NVARCHAR(1),
 [PARSORD] NVARCHAR(8),
 [SUBDECL3G] NVARCHAR(2),
 [SUBDECL] NVARCHAR(2),
 [MSCJUGPPRT] NVARCHAR(4),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1MSCJUGT] INT,
 [UK1CJUGT] INT
    );
END
GO


-- Creating table for FILNAM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filnam')
BEGIN
    CREATE TABLE [filnam] (
     [FILNAM] NVARCHAR(20),
 [DESCR] NVARCHAR(80),
 [FCNUM] INT,
 [DELSTAT] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PRG] NVARCHAR(20),
 [IMPORT] INT,
 [FILTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [INITERM] NVARCHAR(1),
 [FILORDCOL] NVARCHAR(10),
 [FILORDTYP] NVARCHAR(4),
 [FILORDSQL] NVARCHAR(MAX),
 [FOCOMMENT] NVARCHAR(MAX),
 [UKNUM] INT,
 [ROCHAIN] INT,
 [ROLINK] INT,
 [DISTRIBTYP] NVARCHAR(1),
 [DENS] BIT
    );
END
GO


-- Creating table for syntagtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntagtyp')
BEGIN
    CREATE TABLE [syntagtyp] (
     [SYNTAGTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for dualfkeyreject.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualfkeyreject')
BEGIN
    CREATE TABLE [dualfkeyreject] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [COLNAM] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PCOLNAM] NVARCHAR(10),
 [UKCOLS] NVARCHAR(100),
 [CNT] BIGINT,
 [UKNUM] INT
    );
END
GO


-- Creating table for fcorganiz.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcorganiz')
BEGIN
    CREATE TABLE [fcorganiz] (
     [FCNUM] INT,
 [HFCNUM] INT,
 [RELORD] INT,
 [TOPFCNUM] INT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for BSRELDER2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bsrelder2')
BEGIN
    CREATE TABLE [bsrelder2] (
     [BSRELDER] NVARCHAR(5),
 [COLNAM] NVARCHAR(10),
 [SRELORD] INT,
 [PRK1BSRL2] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for vpfcs.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vpfcs')
BEGIN
    CREATE TABLE [vpfcs] (
     [VPTYP] NVARCHAR(1),
 [VPFCS] NVARCHAR(6),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for cnsthier.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnsthier')
BEGIN
    CREATE TABLE [cnsthier] (
     [CNSTROW] INT,
 [CNSTROW2] INT,
 [CNSTRORD] NVARCHAR(1),
 [PRK1CNSTRH] INT
    );
END
GO


-- Creating table for acfpair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acfpair')
BEGIN
    CREATE TABLE [acfpair] (
     [ACFPAIR] NVARCHAR(2),
 [ACDFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [FPAIR] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX),
 [ACFPAIRDER] NVARCHAR(MAX),
 [COMMENT2] NVARCHAR(MAX)
    );
END
GO


-- Creating table for vvfcoltype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvfcoltype')
BEGIN
    CREATE TABLE [vvfcoltype] (
     [VVTYPE] NVARCHAR(1),
 [FCOLTYPE] NVARCHAR(2),
 [VVFCOLTYPE] NVARCHAR(3),
 [VVFCOLTYPP] NVARCHAR(3),
 [ROWORD] INT,
 [CNT] BIGINT,
 [COLTYP] NVARCHAR(1),
 [ACOLTYPE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [VVUK] NVARCHAR(1),
 [VV1TAB] NVARCHAR(1),
 [VVPARSOURC] NVARCHAR(1),
 [VVCHILD] NVARCHAR(1),
 [INUK] NVARCHAR(1),
 [VVREQ] NVARCHAR(1),
 [UNIQVAL] NVARCHAR(1),
 [EMPTYVAL] NVARCHAR(1),
 [VVEMPTYSW] NVARCHAR(1)
    );
END
GO


-- Creating table for mdecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mdecl')
BEGIN
    CREATE TABLE [mdecl] (
     [MDECL] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT
    );
END
GO


-- Creating table for articular.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'articular')
BEGIN
    CREATE TABLE [articular] (
     [ART] NVARCHAR(1),
 [ARTP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ARTICULAR] INT
    );
END
GO


-- Creating table for srel.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srel')
BEGIN
    CREATE TABLE [srel] (
     [SREL] NVARCHAR(5),
 [DFUNC] NVARCHAR(1),
 [SRELDESCR] NVARCHAR(50),
 [SRELTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for syntxsql.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxsql')
BEGIN
    CREATE TABLE [syntxsql] (
     [SQLNUM] INT,
 [INTO] NVARCHAR(50),
 [ERRCNT] INT,
 [WHOLESQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [EXGNTNUM1] NVARCHAR(8),
 [CALLSET] NVARCHAR(8),
 [GROUP] NVARCHAR(60),
 [EXCEPSQL] NVARCHAR(MAX),
 [PERRCNT] INT,
 [PERIODSQL] NVARCHAR(MAX),
 [SAMPLE] NVARCHAR(MAX),
 [SQLEXCEP] NVARCHAR(MAX),
 [FCNUM] INT,
 [IMPORT] INT
    );
END
GO


-- Creating table for dualroot1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualroot1')
BEGIN
    CREATE TABLE [dualroot1] (
     [ROOT1] NVARCHAR(22),
 [ROOT] NVARCHAR(22)
    );
END
GO


-- Creating table for subdecl3gn.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3gn')
BEGIN
    CREATE TABLE [subdecl3gn] (
     [SUBDECL3G] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [CNT] BIGINT,
 [PCT] INT,
 [SUBDECL3GN] NVARCHAR(3),
 [ROWORD] INT
    );
END
GO


-- Creating table for EREL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'erel')
BEGIN
    CREATE TABLE [erel] (
     [EREL] NVARCHAR(5),
 [DESCRIP] NVARCHAR(120),
 [STAGE] INT,
 [STAGENAM] NVARCHAR(16),
 [SEP] NVARCHAR(1),
 [ANACLASS] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PCTINGCVER] DECIMAL(4,1),
 [ROWORD] INT
    );
END
GO


-- Creating table for REPRESOL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'represol')
BEGIN
    CREATE TABLE [represol] (
     [REPRESOL] INT,
 [DESCR] NVARCHAR(80),
 [RCASE] NVARCHAR(1)
    );
END
GO


-- Creating table for msmpl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msmpl')
BEGIN
    CREATE TABLE [msmpl] (
     [MSLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [MSLXDECL] NVARCHAR(2),
 [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(4),
 [MSCJUG] NVARCHAR(3),
 [MSVSTEMIW] NVARCHAR(3),
 [DBTYPE] NVARCHAR(2),
 [MSTRUNK] NVARCHAR(22),
 [LXCLASS] NVARCHAR(1),
 [PRESAORDIF] NVARCHAR(2),
 [MSVSTEMTYP] NVARCHAR(1),
 [SECAOR6] NVARCHAR(1),
 [SECPERF4] NVARCHAR(1),
 [NOAORJUST] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1MSMPL] INT,
 [UK1SSMPL] INT,
 [UK1PI] INT
    );
END
GO


-- Creating table for ATTRLABEL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'attrlabel')
BEGIN
    CREATE TABLE [attrlabel] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [LCOLNAM] NVARCHAR(10),
 [LABELTYP] NVARCHAR(1),
 [SQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [PRK1ALABEL] INT
    );
END
GO


-- Creating table for unmatchedreports.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'unmatchedreports')
BEGIN
    CREATE TABLE [unmatchedreports] (
     [REPORTH] NVARCHAR(5),
 [REPORTD] NVARCHAR(5),
 [CNT] BIGINT
    );
END
GO


-- Creating table for ABBREV.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'abbrev')
BEGIN
    CREATE TABLE [abbrev] (
     [ABBREV] NVARCHAR(6),
 [ABBRDESCR] NVARCHAR(80),
 [TERMTYP] NVARCHAR(1),
 [IMPORT] INT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for is.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'is')
BEGIN
    CREATE TABLE [is] (
     [IS] INT,
 [SENP] INT,
 [BKCHAP] NVARCHAR(4),
 [CNT] BIGINT,
 [HGNTNUM] INT
    );
END
GO


-- Creating table for subdecl_termin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl_termin')
BEGIN
    CREATE TABLE [subdecl_termin] (
     [DECL] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [NUMB] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [TERMEXCEP] NVARCHAR(1),
 [TERMIN] NVARCHAR(12),
 [CNT] BIGINT,
 [UK1SUBDT] INT
    );
END
GO


-- Creating table for rcclassif2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rcclassif2')
BEGIN
    CREATE TABLE [rcclassif2] (
     [BK] INT,
 [VERSE] NVARCHAR(7),
 [TRANSFORM] NVARCHAR(MAX),
 [C1] NVARCHAR(1),
 [PREP] NVARCHAR(1),
 [C3] NVARCHAR(1),
 [INCORP] NVARCHAR(1),
 [ATTRAC] NVARCHAR(1),
 [C6] NVARCHAR(1),
 [C7] NVARCHAR(15),
 [C8] NVARCHAR(1),
 [CLEMPROFIL] NVARCHAR(23),
 [CUPFUNC] NVARCHAR(1),
 [CRCHAN] NVARCHAR(1),
 [CREPORT] NVARCHAR(5),
 [CREPORT2] NVARCHAR(5),
 [CRECNUM] INT,
 [CRPTR] INT,
 [REFCMPL] INT,
 [CRECNUM2] INT,
 [PUPFUNC] NVARCHAR(1),
 [PRCHAN] NVARCHAR(1),
 [PREPORT] NVARCHAR(5),
 [WORD] NVARCHAR(20),
 [PRECNUM] INT,
 [SRCPTR] INT,
 [OSRCPTR] INT,
 [SRCCLASS] NVARCHAR(1),
 [PCASE] NVARCHAR(1),
 [CHLEMPROFI] NVARCHAR(23),
 [CHUPFUNC] NVARCHAR(1),
 [CHRCHAN] NVARCHAR(1),
 [CHREPORT] NVARCHAR(5),
 [CHRECNUM] INT,
 [CHCASE] NVARCHAR(1),
 [PHLEMPROFI] NVARCHAR(23),
 [PHUPFUNC] NVARCHAR(1),
 [PHRCHAN] NVARCHAR(1),
 [PHREPORT] NVARCHAR(5),
 [CLASS] NVARCHAR(1),
 [ECASE] NVARCHAR(1),
 [EUPFUNC] NVARCHAR(1)
    );
END
GO


-- Creating table for organiz2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'organiz2')
BEGIN
    CREATE TABLE [organiz2] (
     [TOPICNUM] INT,
 [COLNAM] NVARCHAR(10),
 [FILNAM] NVARCHAR(20),
 [TOPVALN] INT,
 [TOPVALC] NVARCHAR(26),
 [PRK1ORGNZ2] BIGINT
    );
END
GO


-- Creating table for srootnum.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srootnum')
BEGIN
    CREATE TABLE [srootnum] (
     [ROOT1] NVARCHAR(22),
 [ROOT] NVARCHAR(22),
 [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(4),
 [SROOTNUM] INT
    );
END
GO


-- Creating table for WSTRACK.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wstrack')
BEGIN
    CREATE TABLE [wstrack] (
     [BKCHAPVERS] NVARCHAR(7),
 [GNTNUM] INT,
 [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [LEMMA] NVARCHAR(26),
 [COMMENT] NVARCHAR(MAX),
 [LINKV] NVARCHAR(1),
 [ELLIPS] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [RN] INT,
 [PERIODCMPL] NVARCHAR(1)
    );
END
GO


-- Creating table for CNSTRULES.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrules')
BEGIN
    CREATE TABLE [cnstrules] (
     [CNSTNUM] INT,
 [CNSTPART] NVARCHAR(1),
 [CNSTRULE] INT,
 [UK1CNSTP] INT
    );
END
GO


-- Creating table for vpfcord.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vpfcord')
BEGIN
    CREATE TABLE [vpfcord] (
     [VPFCORD] NVARCHAR(6),
 [DESCR] NVARCHAR(80),
 [VPFCS] NVARCHAR(6),
 [CNT] BIGINT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for CLS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cls')
BEGIN
    CREATE TABLE [cls] (
     [CLS] NVARCHAR(11),
 [CNT] BIGINT
    );
END
GO


-- Creating table for SLEXEME.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'slexeme')
BEGIN
    CREATE TABLE [slexeme] (
     [SLEMPROFIL] NVARCHAR(23),
 [LEXART] NVARCHAR(2)
    );
END
GO


-- Creating table for reportcc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportcc')
BEGIN
    CREATE TABLE [reportcc] (
     [REPORT] NVARCHAR(5),
 [CLASS] NVARCHAR(1),
 [HCLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1REPCC] INT,
 [USCPAIR] NVARCHAR(4),
 [CONVER] NVARCHAR(1),
 [FRAGMENT] NVARCHAR(1)
    );
END
GO


-- Creating table for tensmood.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tensmood')
BEGIN
    CREATE TABLE [tensmood] (
     [TENSMOOD] NVARCHAR(2),
 [TENS] NVARCHAR(1),
 [MOOD] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for cat.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cat')
BEGIN
    CREATE TABLE [cat] (
     [LXCAT] NVARCHAR(1),
 [FCAT] NVARCHAR(1),
 [LXCATNAME] NVARCHAR(14),
 [FCATNAME] NVARCHAR(14),
 [CATTYP] NVARCHAR(12),
 [INFLECTED] NVARCHAR(1),
 [IHFUNC] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for chapperiod.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chapperiod')
BEGIN
    CREATE TABLE [chapperiod] (
     [BK] INT,
 [CHAP] NVARCHAR(4),
 [PERIOD] INT
    );
END
GO


-- Creating table for structypa.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'structypa')
BEGIN
    CREATE TABLE [structypa] (
     [DNFUNC] NVARCHAR(1),
 [DNCAT] NVARCHAR(1),
 [SPART] NVARCHAR(1),
 [FREL] NVARCHAR(2),
 [STRUCTYPA] NVARCHAR(1),
 [MIN_GREPOR] NVARCHAR(5),
 [MAX_GREPOR] NVARCHAR(5),
 [CNT] BIGINT
    );
END
GO


-- Creating table for USLINKAGSET.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uslinkagset')
BEGIN
    CREATE TABLE [uslinkagset] (
     [FCNT] INT,
 [CAT] NVARCHAR(1),
 [FLINKAGSET] NVARCHAR(3),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for dualuk.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualuk')
BEGIN
    CREATE TABLE [dualuk] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [UKCOLS] NVARCHAR(100),
 [UK1UKCOLN] INT,
 [UKWHERE] NVARCHAR(100),
 [UK1UK] INT,
 [UK1DUALUK] INT
    );
END
GO


-- Creating table for SYSTCOLFIL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systcolfil')
BEGIN
    CREATE TABLE [systcolfil] (
     [SYSTCOL] NVARCHAR(10),
 [FILNAM] NVARCHAR(20),
 [PRK1SCF] INT
    );
END
GO


-- Creating table for spart.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'spart')
BEGIN
    CREATE TABLE [spart] (
     [SPART1] NVARCHAR(1),
 [SPART] NVARCHAR(1),
 [CNT] BIGINT,
 [MDESCR] NVARCHAR(120),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for mlxdeclgnd.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdeclgnd')
BEGIN
    CREATE TABLE [mlxdeclgnd] (
     [MLXDECL] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [CNT] BIGINT,
 [PCT] INT,
 [MLXDECLGND] NVARCHAR(3),
 [ROWORD] INT
    );
END
GO


-- Creating table for CORRESP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corresp')
BEGIN
    CREATE TABLE [corresp] (
     [GNTNUM] INT,
 [SUBGNTNUM] INT,
 [REPORT] NVARCHAR(5),
 [PROX] NVARCHAR(1),
 [PRK1CORSP] INT
    );
END
GO


-- Creating table for lemmast.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemmast')
BEGIN
    CREATE TABLE [lemmast] (
     [LEMPROFIL] NVARCHAR(23),
 [UPFUNC] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [SECRTYP] NVARCHAR(1),
 [SECRTYPREQ] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [R2HDWDKIND] NVARCHAR(10),
 [XXPOSTPOS] NVARCHAR(1)
    );
END
GO


-- Creating table for EXNONE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exnone')
BEGIN
    CREATE TABLE [exnone] (
     [SQLNUM] INT,
 [REVIEWDATE] DATE
    );
END
GO


-- Creating table for INTERNETDEFINITIONS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'internetdefinitions')
BEGIN
    CREATE TABLE [internetdefinitions] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1IDEF] INT
    );
END
GO


-- Creating table for rel5.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rel5')
BEGIN
    CREATE TABLE [rel5] (
     [REL2] INT,
 [RECNUM] INT,
 [SUBRECNUM] INT
    );
END
GO


-- Creating table for fkr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fkr')
BEGIN
    CREATE TABLE [fkr] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [FCOLNUM] INT,
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [UK1UKCOLN] INT,
 [FKRTYP] NVARCHAR(1),
 [UK1FKR] INT,
 [EMPTYVAL] NVARCHAR(1),
 [CNT] BIGINT,
 [FORK2] INT,
 [FKRSQL] NVARCHAR(MAX),
 [ERRCNT] INT,
 [FKRALL] BIT,
 [FKRALLSQL] NVARCHAR(MAX),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for gnttag_xref.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gnttag_xref')
BEGIN
    CREATE TABLE [gnttag_xref] (
     [GNTTAG] NVARCHAR(1),
 [GNTNUM] INT,
 [PRK1GTXR] INT
    );
END
GO


-- Creating table for srootms.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'srootms')
BEGIN
    CREATE TABLE [srootms] (
     [ROOT] NVARCHAR(22),
 [MSLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [SROOTNUM] INT,
 [RSROOTNUM] NVARCHAR(1),
 [RMSPSR] INT,
 [RSRPMS] INT,
 [SROOTMSNUM] INT,
 [SROOTCMPL] NVARCHAR(1),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ppproto.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppproto')
BEGIN
    CREATE TABLE [ppproto] (
     [SSMPL] NVARCHAR(20),
 [PPART] NVARCHAR(1),
 [PTRUNK] NVARCHAR(22),
 [CJUG] NVARCHAR(1),
 [PPPROTO] NVARCHAR(20),
 [TYP13LX] NVARCHAR(3),
 [TYP13] NVARCHAR(3),
 [SECPTRUNK] NVARCHAR(1),
 [SECJUG] NVARCHAR(1),
 [LXCJUG] NVARCHAR(3),
 [MSLEMMA] NVARCHAR(20),
 [MSACC] NVARCHAR(2),
 [SSACC] NVARCHAR(2)
    );
END
GO


-- Creating table for ASMPOS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asmpos')
BEGIN
    CREATE TABLE [asmpos] (
     [ASMPOS] INT,
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for btype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btype')
BEGIN
    CREATE TABLE [btype] (
     [BTYPE1] NVARCHAR(1),
 [BTYPE] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [SUBDECL3G] NVARCHAR(2),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1BTYPDCL] INT
    );
END
GO


-- Creating table for rul.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rul')
BEGIN
    CREATE TABLE [rul] (
     [RULNUM] INT,
 [MODRULMOD] INT,
 [MODRUL] INT,
 [MODRULDESC] NVARCHAR(80)
    );
END
GO


-- Creating table for PARS71.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pars71')
BEGIN
    CREATE TABLE [pars71] (
     [PARS71] NVARCHAR(7),
 [PARSCLASS] NVARCHAR(1),
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [MOOD] NVARCHAR(1),
 [PERS] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [ROWORD3] INT
    );
END
GO


-- Creating table for SETTING_OPTION_IDEAS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'setting_option_ideas')
BEGIN
    CREATE TABLE [setting_option_ideas] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1SOI] INT
    );
END
GO


-- Creating table for MSVTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msvtyp')
BEGIN
    CREATE TABLE [msvtyp] (
     [MSVTYP] NVARCHAR(3),
 [AORISTTYP] NVARCHAR(1),
 [SIGMATIC3] NVARCHAR(1),
 [MIW] NVARCHAR(1),
 [AORCJUG] NVARCHAR(1),
 [ROOTTYP] NVARCHAR(4),
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for FKTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fktyp')
BEGIN
    CREATE TABLE [fktyp] (
     [FKTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for TOPFCNUM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'topfcnum')
BEGIN
    CREATE TABLE [topfcnum] (
     [TOPFCNUM] INT,
 [DESCR] NVARCHAR(80),
 [FCFALLTHRU] INT
    );
END
GO


-- Creating table for GRAMTAGGNTNUM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gramtaggntnum')
BEGIN
    CREATE TABLE [gramtaggntnum] (
     [GRAMTAG] INT,
 [GNTNUM2] INT,
 [GNTNUM] INT,
 [SENP] INT,
 [BKCHAPVERS] NVARCHAR(7),
 [PRK1GCNUM] INT
    );
END
GO


-- Creating table for predtyp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'predtyp2')
BEGIN
    CREATE TABLE [predtyp2] (
     [PREDTYP2] INT,
 [LINKV] NVARCHAR(1),
 [TRUEPASS] NVARCHAR(1),
 [PREDTYP] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [ACDFUNC] NVARCHAR(1)
    );
END
GO


-- Creating table for MJSTRUCTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mjstructyp')
BEGIN
    CREATE TABLE [mjstructyp] (
     [MJSTRUCTYP] NVARCHAR(2),
 [ACDFUNC] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT,
 [IMPORT] INT
    );
END
GO


-- Creating table for MULTISUBCOLDEF.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'multisubcoldef')
BEGIN
    CREATE TABLE [multisubcoldef] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1MSCD] INT
    );
END
GO


-- Creating table for NSTWORDS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nstwords')
BEGIN
    CREATE TABLE [nstwords] (
     [NSTWORD] NVARCHAR(26),
 [STWORD] NVARCHAR(26),
 [NSTREAS] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1NSTW] INT
    );
END
GO


-- Creating table for chapdrsen.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chapdrsen')
BEGIN
    CREATE TABLE [chapdrsen] (
     [DRSEN] INT
    );
END
GO


-- Creating table for fcoltypeobs.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcoltypeobs')
BEGIN
    CREATE TABLE [fcoltypeobs] (
     [FCOLTYPE] NVARCHAR(2),
 [FCOLTYPEO] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX),
 [EMPTYVAL] NVARCHAR(1),
 [VVEMPTYSW] NVARCHAR(1),
 [UNIQVAL] NVARCHAR(1),
 [VVREQ] NVARCHAR(1),
 [INUK] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for lxproto.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxproto')
BEGIN
    CREATE TABLE [lxproto] (
     [LXPROTO] NVARCHAR(20),
 [LXUPPER] NVARCHAR(1),
 [LXACC] NVARCHAR(2),
 [LSMPLART] NVARCHAR(2),
 [LSMPLLCLAS] NVARCHAR(1)
    );
END
GO


-- Creating table for lemrepsemopcasevt.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemrepsemopcasevt')
BEGIN
    CREATE TABLE [lemrepsemopcasevt] (
     [LEMMA] NVARCHAR(26),
 [REPORT] NVARCHAR(5),
 [SEMFUNC] NVARCHAR(5),
 [CASE] NVARCHAR(1),
 [VERBTYPE] NVARCHAR(1),
 [UK1LRSCV] INT,
 [CNT] BIGINT,
 [PCT] INT,
 [MIN_GNTNUM] INT,
 [MAX_GNTNUM] INT
    );
END
GO


-- Creating table for postcomp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'postcomp')
BEGIN
    CREATE TABLE [postcomp] (
     [POSTCOMP] NVARCHAR(8),
 [CNT] BIGINT
    );
END
GO


-- Creating table for progreg.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'progreg')
BEGIN
    CREATE TABLE [progreg] (
     [PROGREG] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT,
 [PCT] INT
    );
END
GO


-- Creating table for mv2neg5.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mv2neg5')
BEGIN
    CREATE TABLE [mv2neg5] (
     [BKCHAPVERS] NVARCHAR(7),
 [GNTNUM] INT,
 [MV2NEG] NVARCHAR(1),
 [NEGMO] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [REPORT] NVARCHAR(5),
 [CLASS1] NVARCHAR(1),
 [MVPTR1] INT,
 [MOOD2] NVARCHAR(1),
 [MVPTR2] INT,
 [DESCRNU] NVARCHAR(80)
    );
END
GO


-- Creating table for FILAREA.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'filarea')
BEGIN
    CREATE TABLE [filarea] (
     [FILAREANUM] INT,
 [FILAREA] NVARCHAR(100)
    );
END
GO


-- Creating table for corresp3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corresp3')
BEGIN
    CREATE TABLE [corresp3] (
     [RECNUM] INT,
 [SUBRECNUM] INT,
 [PRIM] NVARCHAR(1)
    );
END
GO


-- Creating table for cnstpmast.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpmast')
BEGIN
    CREATE TABLE [cnstpmast] (
     [CNSTNUM] INT,
 [CNSTPART] NVARCHAR(1),
 [LEMMA] NVARCHAR(26),
 [CNSTORD] INT,
 [GREL] NVARCHAR(5),
 [REPORT] NVARCHAR(5),
 [NDESCR] NVARCHAR(80),
 [OPTREQ] NVARCHAR(1),
 [LEADPART] NVARCHAR(1),
 [ROWORDIN] INT,
 [COMMENT] NVARCHAR(MAX),
 [REGENSQL] NVARCHAR(MAX),
 [EXCONJUNCT] NVARCHAR(1),
 [PARTTYP] NVARCHAR(2),
 [WDSPERPART] NVARCHAR(1),
 [LXCLASS] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [CLAUSTYP] NVARCHAR(5),
 [UNIQGNTNUM] BIT,
 [CASE] NVARCHAR(1),
 [ALTREPORT] NVARCHAR(1),
 [ALTLEM] NVARCHAR(1),
 [NEGELLIP] NVARCHAR(1),
 [KAIGRPREQ] NVARCHAR(1),
 [NEGMORUL] NVARCHAR(1),
 [NEGALLSOM] NVARCHAR(1),
 [CNSTTRIGRS] NVARCHAR(MAX),
 [CNT] BIGINT,
 [NEGREDO] NVARCHAR(1),
 [UK1CNSTP] INT
    );
END
GO


-- Creating table for cnstpart.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstpart')
BEGIN
    CREATE TABLE [cnstpart] (
     [CNSTPART] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for rcclassif1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rcclassif1')
BEGIN
    CREATE TABLE [rcclassif1] (
     [BK] INT,
 [VERSE] NVARCHAR(7),
 [TRANSFORM] NVARCHAR(MAX),
 [C1] NVARCHAR(1),
 [PREP] NVARCHAR(1),
 [C3] NVARCHAR(1),
 [INCORP] NVARCHAR(1),
 [ATTRAC] NVARCHAR(1),
 [C6] NVARCHAR(1),
 [C7] NVARCHAR(15),
 [C8] NVARCHAR(1),
 [CLEMPROFIL] NVARCHAR(23),
 [CUPFUNC] NVARCHAR(1),
 [CFREL] NVARCHAR(2),
 [CREPORT] NVARCHAR(5),
 [CREPORT2] NVARCHAR(5),
 [CRECNUM] INT,
 [CRPTR] INT,
 [REFCMPL] INT,
 [CRECNUM2] INT,
 [PUPFUNC] NVARCHAR(1),
 [PFREL] NVARCHAR(2),
 [PREPORT] NVARCHAR(5),
 [WORD] NVARCHAR(20),
 [PRECNUM] INT,
 [SRCPTR] INT,
 [OSRCPTR] INT,
 [SRCCLASS] NVARCHAR(1),
 [PCASE] NVARCHAR(1),
 [CHLEMPROFI] NVARCHAR(23),
 [CHUPFUNC] NVARCHAR(1),
 [CHFREL] NVARCHAR(2),
 [CHREPORT] NVARCHAR(5),
 [CHRECNUM] INT,
 [CHCASE] NVARCHAR(1),
 [PHLEMPROFI] NVARCHAR(23),
 [PHUPFUNC] NVARCHAR(1),
 [PHFREL] NVARCHAR(2),
 [PHREPORT] NVARCHAR(5),
 [PHCLASS] NVARCHAR(1),
 [ECLASS] NVARCHAR(1),
 [ECASE] NVARCHAR(1),
 [EUPFUNC] NVARCHAR(1),
 [ERECNUM] INT
    );
END
GO


-- Creating table for inheritcol3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol3')
BEGIN
    CREATE TABLE [inheritcol3] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [FKEY1COL] INT,
 [FK2] NVARCHAR(10),
 [PFILNAM2] NVARCHAR(20),
 [PUK2] NVARCHAR(10),
 [PCOLNAM] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for BACKS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'backs')
BEGIN
    CREATE TABLE [backs] (
     [BTYPE] NVARCHAR(2),
 [BACKDOMAIN] NVARCHAR(1),
 [BACK] NVARCHAR(10),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1BACKS] INT
    );
END
GO


-- Creating table for acchain.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'acchain')
BEGIN
    CREATE TABLE [acchain] (
     [ACCHAIN] INT,
 [ACCHAINWDS] BIGINT,
 [ACCCNT] INT,
 [ACCHAINTPP] BIT,
 [ACCHAINTPN] BIT,
 [ACCHAINTPG] BIT,
 [ACCHAINTPE] BIT,
 [ACCHAINTP2] BIT,
 [ACCHAINTPI] BIT
    );
END
GO


-- Creating table for accrulexcep.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrulexcep')
BEGIN
    CREATE TABLE [accrulexcep] (
     [ACCRUL0] INT,
 [ACCRULE] INT,
 [ACCRUL] INT,
 [DESCR] NVARCHAR(80),
 [DFLTRECES] NVARCHAR(1),
 [ACCSQL] NVARCHAR(MAX),
 [LABELAR07] NVARCHAR(MAX),
 [EXACCRUL] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for clclass8.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clclass8')
BEGIN
    CREATE TABLE [clclass8] (
     [CLCLASS8] NVARCHAR(1),
 [CLCLAS8NAM] NVARCHAR(20),
 [LEXCLASS] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for REDEFINES.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'redefines')
BEGIN
    CREATE TABLE [redefines] (
     [COLNAM1] NVARCHAR(10),
 [BYTEPOS] INT,
 [COLNAM] NVARCHAR(10),
 [PRK1DEDEF] INT
    );
END
GO


-- Creating table for modrulmenu.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modrulmenu')
BEGIN
    CREATE TABLE [modrulmenu] (
     [MODRULMOD] INT,
 [MODRULMENU] INT,
 [DESCR] NVARCHAR(80),
 [PROCNAM] NVARCHAR(20),
 [BASFILNAM] NVARCHAR(20),
 [MODRULMPRG] NVARCHAR(MAX)
    );
END
GO


-- Creating table for syntxsqlobs.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxsqlobs')
BEGIN
    CREATE TABLE [syntxsqlobs] (
     [SQLNUM] INT,
 [INTO] NVARCHAR(50),
 [WHOLESQL] NVARCHAR(MAX),
 [COMMENT] NVARCHAR(MAX),
 [FIELDLIST] NVARCHAR(80),
 [LONGPARM] NVARCHAR(MAX),
 [OBS] INT,
 [EXRECNUM1] NVARCHAR(8),
 [CALLSET] NVARCHAR(8),
 [FROM] NVARCHAR(120),
 [WHERE] NVARCHAR(140),
 [GROUP] NVARCHAR(254),
 [HAVING] NVARCHAR(110),
 [UNION] NVARCHAR(25),
 [TEMPINTO] NVARCHAR(25),
 [RULE] NVARCHAR(60),
 [FIELDS] NVARCHAR(80),
 [HITSQL] NVARCHAR(MAX),
 [HITSQLGRP] NVARCHAR(MAX),
 [OVERNUM] INT,
 [EXRECNUM2] NVARCHAR(8),
 [ONESENSKIP] INT,
 [REQEXRUL] NVARCHAR(1)
    );
END
GO


-- Creating table for codpoloutlinsqlnum.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'codpoloutlinsqlnum')
BEGIN
    CREATE TABLE [codpoloutlinsqlnum] (
     [CORD] NVARCHAR(9),
 [LEV] INT,
 [HCODPOLNUM] INT,
 [CODPOLNUM] INT,
 [POLDESCR] NVARCHAR(100),
 [SQLNUM] INT,
 [INTO] NVARCHAR(50),
 [VALIDATE] NVARCHAR(1),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for FINDINDX.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'findindx')
BEGIN
    CREATE TABLE [findindx] (
     [FINDINDX] NVARCHAR(100),
 [COMMENT] NVARCHAR(MAX),
 [SQL] NVARCHAR(MAX),
 [PRK1FNDX] INT
    );
END
GO


-- Creating table for scrfilter.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrfilter')
BEGIN
    CREATE TABLE [scrfilter] (
     [COLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for wordu2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'wordu2')
BEGIN
    CREATE TABLE [wordu2] (
     [VERSE] NVARCHAR(7),
 [WORD] NVARCHAR(20),
 [LEMMA] NVARCHAR(26),
 [CLASS] NVARCHAR(1),
 [RECNUM] INT,
 [STWORD] NVARCHAR(26),
 [CWORD] NVARCHAR(26),
 [WORDU2] NVARCHAR(42)
    );
END
GO


-- Creating table for utf8p.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8p')
BEGIN
    CREATE TABLE [utf8p] (
     [UNICODE] NVARCHAR(4),
 [UTF8P] NVARCHAR(3),
 [UTF8PHEX] NVARCHAR(8),
 [UPPER] NVARCHAR(1),
 [GCLET] NVARCHAR(1),
 [ACCENT] NVARCHAR(1),
 [BREATHER] NVARCHAR(1),
 [IOTASUB] NVARCHAR(1),
 [DIERESIS] NVARCHAR(1),
 [UNUSED] NVARCHAR(1),
 [CD1] INT,
 [CD2] INT,
 [CD3] INT,
 [COLAT] NVARCHAR(1)
    );
END
GO


-- Creating table for lxdtrmtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxdtrmtyp')
BEGIN
    CREATE TABLE [lxdtrmtyp] (
     [LXDTRMTYP] INT,
 [DESCR] NVARCHAR(80),
 [HDDEP] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for FKTRACE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fktrace')
BEGIN
    CREATE TABLE [fktrace] (
     [FILNAM] NVARCHAR(30),
 [COLNAM] NVARCHAR(30),
 [TRACENUM] INT,
 [STEP] INT,
 [OFILNAM] NVARCHAR(30),
 [OCOLNAM] NVARCHAR(30),
 [COLTYPE2] NVARCHAR(3),
 [PFILNAM] NVARCHAR(30),
 [PCOLNAM] NVARCHAR(30),
 [COLTYPE3] NVARCHAR(3),
 [FKEYNUM] INT,
 [PUKNUM] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for syntxctrl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxctrl')
BEGIN
    CREATE TABLE [syntxctrl] (
     [RECNUM] INT,
 [SQLNUM] INT
    );
END
GO


-- Creating table for LXREPDTRM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxrepdtrm')
BEGIN
    CREATE TABLE [lxrepdtrm] (
     [REPSET] NVARCHAR(5),
 [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [UK1LEX] INT,
 [PRK1LXREPD] INT
    );
END
GO


-- Creating table for termin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'termin')
BEGIN
    CREATE TABLE [termin] (
     [TERMIN] NVARCHAR(12),
 [CNT] BIGINT
    );
END
GO


-- Creating table for clclass9.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clclass9')
BEGIN
    CREATE TABLE [clclass9] (
     [CLCLASS9] NVARCHAR(1),
 [CLCLAS9NAM] NVARCHAR(20),
 [THRAXCLASS] NVARCHAR(1),
 [CLCLASS8] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for iacctyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctyp')
BEGIN
    CREATE TABLE [iacctyp] (
     [CLITICTYPE] NVARCHAR(1),
 [IPACCTYP] NVARCHAR(1),
 [IACCTYP] NVARCHAR(1),
 [ACCENTED] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [INFLCNT] BIGINT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for thraxclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'thraxclass')
BEGIN
    CREATE TABLE [thraxclass] (
     [THRAXCLASS] NVARCHAR(1),
 [THCLASSNAM] NVARCHAR(20),
 [NOMCLASS] NVARCHAR(1),
 [DECLD] NVARCHAR(1),
 [CJUGV] NVARCHAR(1),
 [M4CLASS] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for inheritcol2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inheritcol2')
BEGIN
    CREATE TABLE [inheritcol2] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [PCOLNAM] NVARCHAR(10),
 [EMPTYVAL] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for adjcomp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjcomp')
BEGIN
    CREATE TABLE [adjcomp] (
     [TRANSIN] NVARCHAR(1),
 [AC] NVARCHAR(1),
 [ADJCOMP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for btype_subdecl3g.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btype_subdecl3g')
BEGIN
    CREATE TABLE [btype_subdecl3g] (
     [SUBDECL3G] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [BTYPE] NVARCHAR(2),
 [BACKDOMAIN] NVARCHAR(1),
 [BACK] NVARCHAR(10),
 [BACKEXCEP] NVARCHAR(1)
    );
END
GO


-- Creating table for corresp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'corresp2')
BEGIN
    CREATE TABLE [corresp2] (
     [RECNUM] INT,
 [KAIGRP] INT,
 [KAITYP] NVARCHAR(1),
 [KAISUB] NVARCHAR(1),
 [SUBRECNUM] INT,
 [SHARDINF] INT,
 [SUBTYP] NVARCHAR(1),
 [COMPLSEN] INT,
 [SUBCMPLSEN] INT,
 [PROX] INT,
 [REPORT] NVARCHAR(5)
    );
END
GO


-- Creating table for vpfcompon_xref.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vpfcompon_xref')
BEGIN
    CREATE TABLE [vpfcompon_xref] (
     [GNTNUM] INT,
 [DC1GNTNUM] INT,
 [VPFCOMPON] NVARCHAR(1),
 [VPFPOS] INT,
 [PRK1VPCOMP] INT
    );
END
GO


-- Creating table for AUGMENT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'augment')
BEGIN
    CREATE TABLE [augment] (
     [AUG1] NVARCHAR(5),
 [AUG2] NVARCHAR(7),
 [AUGEXCEP] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1AUG] INT,
 [COMMENT] NVARCHAR(MAX),
 [AUGTYP] NVARCHAR(1)
    );
END
GO


-- Creating table for ukerr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ukerr')
BEGIN
    CREATE TABLE [ukerr] (
     [FILNAM] NVARCHAR(30),
 [UKNUM] INT,
 [UKSQL] NVARCHAR(150)
    );
END
GO


-- Creating table for rulnumsql.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rulnumsql')
BEGIN
    CREATE TABLE [rulnumsql] (
     [RULNUMSQL] INT,
 [RULNUM] INT,
 [SQLNUM] INT
    );
END
GO


-- Creating table for gendexcep.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gendexcep')
BEGIN
    CREATE TABLE [gendexcep] (
     [GENDEXCEP1] NVARCHAR(1),
 [GENDEXCEP] NVARCHAR(1),
 [HEADTYP] NVARCHAR(1),
 [GREL] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for voic.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'voic')
BEGIN
    CREATE TABLE [voic] (
     [VOIC] NVARCHAR(1),
 [VDESCR] NVARCHAR(20),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for subdecl3g_ptcdomain.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g_ptcdomain')
BEGIN
    CREATE TABLE [subdecl3g_ptcdomain] (
     [SUBDECL3GP] NVARCHAR(2),
 [SUBDECL3G] NVARCHAR(2),
 [PTCDOMAIN] NVARCHAR(3),
 [SDECL3GPTC] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [DECLLIST] NVARCHAR(40),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for greport2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'greport2')
BEGIN
    CREATE TABLE [greport2] (
     [GREPORT1] NVARCHAR(2),
 [GREPORT2] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CNT_REPORT] BIGINT,
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for CHAPSEN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'chapsen')
BEGIN
    CREATE TABLE [chapsen] (
     [BK] INT,
 [BKCHAP] NVARCHAR(4),
 [SENP] INT,
 [CHAPSEN] INT
    );
END
GO


-- Creating table for attrsjust.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'attrsjust')
BEGIN
    CREATE TABLE [attrsjust] (
     [ACDFUNC] NVARCHAR(1),
 [ATTRSJUST] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for XHFUNC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'xhfunc')
BEGIN
    CREATE TABLE [xhfunc] (
     [XHFUNC] NVARCHAR(1),
 [XHFUNCNAM] NVARCHAR(14),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for lemgov_opcase.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemgov_opcase')
BEGIN
    CREATE TABLE [lemgov_opcase] (
     [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [CASEDER] NVARCHAR(1),
 [MANYONE] NVARCHAR(1),
 [UK1LEX] INT,
 [UK1LGOVOP] INT,
 [CNT] BIGINT,
 [DISTINCTIO] NVARCHAR(20)
    );
END
GO


-- Creating table for gamenu4.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu4')
BEGIN
    CREATE TABLE [gamenu4] (
     [MODRULNUM2] INT,
 [MODRULDESC] NVARCHAR(80),
 [SQLNUM] INT,
 [EXCEP] INT,
 [GENDEXCEP] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for MARKER.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'marker')
BEGIN
    CREATE TABLE [marker] (
     [MARKER] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for SENP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'senp')
BEGIN
    CREATE TABLE [senp] (
     [BK] INT,
 [PERIOD] INT,
 [SENP] INT,
 [BKVERS] NVARCHAR(13),
 [SEN] INT
    );
END
GO


-- Creating table for SUBSET.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subset')
BEGIN
    CREATE TABLE [subset] (
     [FILNAM] NVARCHAR(30),
 [COLNAM] NVARCHAR(30),
 [SUBCOLNAM] NVARCHAR(30),
 [WHERE] NVARCHAR(50)
    );
END
GO


-- Creating table for VERSESQL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'versesql')
BEGIN
    CREATE TABLE [versesql] (
     [BKCHAPVERS] NVARCHAR(7),
 [VS] INT,
 [COMMENT] NVARCHAR(MAX),
 [DESCR] NVARCHAR(80),
 [COMMENT2] NVARCHAR(MAX)
    );
END
GO


-- Creating table for cliticrul.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cliticrul')
BEGIN
    CREATE TABLE [cliticrul] (
     [CLITICRUL] INT,
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for cjug.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cjug')
BEGIN
    CREATE TABLE [cjug] (
     [CJUG] NVARCHAR(1),
 [PPART] NVARCHAR(1),
 [CJUGDESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [MIWTYP] NVARCHAR(1),
 [THEMATIC] NVARCHAR(1),
 [ROWORD] INT,
 [MN_SSLEMMA] NVARCHAR(26),
 [MX_SSLEMMA] NVARCHAR(26),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for sqltyp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqltyp2')
BEGIN
    CREATE TABLE [sqltyp2] (
     [SQLTYP2] INT,
 [DESCR] NVARCHAR(80),
 [SQLTYP] INT
    );
END
GO


-- Creating table for LXCAT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxcat')
BEGIN
    CREATE TABLE [lxcat] (
     [LXCAT] NVARCHAR(1),
 [LXCATNAME] NVARCHAR(14),
 [PARSED] NVARCHAR(1),
 [OSC] NVARCHAR(1),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [DEFDFUNC] NVARCHAR(1),
 [DHCFUNC] NVARCHAR(1),
 [CATSTRUC] NVARCHAR(6),
 [CATSTRUNAM] NVARCHAR(22)
    );
END
GO


-- Creating table for syntxrel.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxrel')
BEGIN
    CREATE TABLE [syntxrel] (
     [RULNUM] INT,
 [SQLNUM] INT,
 [OVERNUMS] NVARCHAR(10)
    );
END
GO


-- Creating table for claustypobs.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'claustypobs')
BEGIN
    CREATE TABLE [claustypobs] (
     [RECNUM] INT,
 [REPORT] NVARCHAR(5),
 [RCHAN] NVARCHAR(1),
 [UPFUNC] NVARCHAR(1),
 [UNIT] NVARCHAR(5),
 [PHRAS2] NVARCHAR(5),
 [VOIC] NVARCHAR(1),
 [VT] NVARCHAR(1),
 [LEMPROFIL] NVARCHAR(23),
 [DEPEND] INT,
 [CLASS] NVARCHAR(1),
 [SUPTR] INT,
 [OC] NVARCHAR(5),
 [OCLASS] NVARCHAR(1),
 [PN] NVARCHAR(5),
 [PCLASS] NVARCHAR(1),
 [DO] NVARCHAR(5),
 [DCLASS] NVARCHAR(1),
 [DREPORT2] NVARCHAR(5),
 [ADVERB] NVARCHAR(1),
 [IO] NVARCHAR(1),
 [CLAPREDTP1] NVARCHAR(1),
 [CLAPREDTYP] NVARCHAR(2),
 [PERIF] NVARCHAR(1),
 [SUBJ] NVARCHAR(1),
 [HRECNUM] INT,
 [HREPORT] NVARCHAR(5),
 [HLEMPROFIL] NVARCHAR(23),
 [HUNIT] NVARCHAR(5),
 [CLAPRED] NVARCHAR(75),
 [UNIT1] NVARCHAR(5),
 [RECNUMA] INT,
 [FTORD] INT,
 [SUBRECNUM] INT
    );
END
GO


-- Creating table for trunk.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'trunk')
BEGIN
    CREATE TABLE [trunk] (
     [TRUNK] NVARCHAR(22),
 [CNT] BIGINT
    );
END
GO


-- Creating table for cnstmenu.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstmenu')
BEGIN
    CREATE TABLE [cnstmenu] (
     [CNSTSNUM] INT,
 [ROWORD3] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [FILNAM] NVARCHAR(20),
 [FKEYNAM] NVARCHAR(8),
 [CURSORNAM] NVARCHAR(20)
    );
END
GO


-- Creating table for r2report.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'r2report')
BEGIN
    CREATE TABLE [r2report] (
     [REPORT] NVARCHAR(5),
 [R2DFUNC] NVARCHAR(6),
 [R2SCLASS] NVARCHAR(12)
    );
END
GO


-- Creating table for stat.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stat')
BEGIN
    CREATE TABLE [stat] (
     [STAT] NVARCHAR(5)
    );
END
GO


-- Creating table for predtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'predtyp')
BEGIN
    CREATE TABLE [predtyp] (
     [ADJCOMP] NVARCHAR(1),
 [FTHRUORD] INT,
 [PREDTYP] NVARCHAR(2),
 [PREDDESCR] NVARCHAR(75),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for SGAPJUST.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sgapjust')
BEGIN
    CREATE TABLE [sgapjust] (
     [SGAPJUST] INT,
 [SGAPTYP] NVARCHAR(40),
 [SCTRTYP] NVARCHAR(1),
 [CNTWHOLE] INT,
 [CNTDET] INT,
 [PCT] INT,
 [REALGAP] NVARCHAR(1),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for scr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scr')
BEGIN
    CREATE TABLE [scr] (
     [SCRNUM] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [TRIG] NVARCHAR(4),
 [FROMFILNAM] NVARCHAR(20),
 [BASFILNAM] NVARCHAR(20),
 [PROCNAM] NVARCHAR(20)
    );
END
GO


-- Creating table for roots.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'roots')
BEGIN
    CREATE TABLE [roots] (
     [ROOT] NVARCHAR(22),
 [MSLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [ROOTNUM] INT,
 [UK1ROOTS] INT
    );
END
GO


-- Creating table for sqltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sqltyp')
BEGIN
    CREATE TABLE [sqltyp] (
     [SQLTYP] INT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for utf8omega2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8omega2')
BEGIN
    CREATE TABLE [utf8omega2] (
     [CD1] INT,
 [CD2] INT,
 [CD3] INT,
 [PREACC] NVARCHAR(3),
 [UTF8] NVARCHAR(3),
 [CR1] NVARCHAR(1),
 [CR2] NVARCHAR(1),
 [CR3] NVARCHAR(1),
 [GCLET] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [ACCENT] NVARCHAR(1),
 [BREATHER] NVARCHAR(1),
 [TONIC] NVARCHAR(1),
 [IOTASUB] NVARCHAR(1),
 [DIERESIS] NVARCHAR(1),
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for EXAMPLE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'example')
BEGIN
    CREATE TABLE [example] (
     [BKCHAPVERS] NVARCHAR(7),
 [EXAMPLE] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1EXMPL] INT
    );
END
GO


-- Creating table for cnstfkmenu.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstfkmenu')
BEGIN
    CREATE TABLE [cnstfkmenu] (
     [COMMENT] NVARCHAR(MAX),
 [CNSTMENUNU] INT
    );
END
GO


-- Creating table for mlxdecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlxdecl')
BEGIN
    CREATE TABLE [mlxdecl] (
     [MLXDECL] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [DECLLIST] NVARCHAR(40),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for scrhist.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'scrhist')
BEGIN
    CREATE TABLE [scrhist] (
     [SCRNUM] INT,
 [SCRDATIME] DATETIME
    );
END
GO


-- Creating table for ptcmlexeme.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcmlexeme')
BEGIN
    CREATE TABLE [ptcmlexeme] (
     [PTCMLEMMA] NVARCHAR(26),
 [PTCMSLEMMA] NVARCHAR(26),
 [CLASS] NVARCHAR(1),
 [PREFIX] NVARCHAR(18),
 [PPART] NVARCHAR(1),
 [PPMLEMMA] NVARCHAR(26),
 [MLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [PTCDOMAIN] NVARCHAR(3),
 [UK1MLEX] INT,
 [UK1PPSUB] INT,
 [UK1PTCSMPL] INT,
 [UK1PI] INT,
 [UK1PTC] INT
    );
END
GO


-- Creating table for negreltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negreltyp')
BEGIN
    CREATE TABLE [negreltyp] (
     [NEGRELTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [NEGHDESCR] NVARCHAR(25),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX),
 [NRTYPSQL] NVARCHAR(MAX),
 [NRTYPSQL1] NVARCHAR(MAX),
 [NRTYPSQL2] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for btype2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'btype2')
BEGIN
    CREATE TABLE [btype2] (
     [BTYPE2] NVARCHAR(4),
 [BTYPE] NVARCHAR(2),
 [BACKDOMAIN] NVARCHAR(1),
 [BACKEXCEP] NVARCHAR(1),
 [BACK] NVARCHAR(10),
 [CNT] BIGINT
    );
END
GO


-- Creating table for RREPDERX.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rrepderx')
BEGIN
    CREATE TABLE [rrepderx] (
     [REPORT] NVARCHAR(5),
 [COLNAM] NVARCHAR(10),
 [PRK1REPDX] INT,
 [SDREPORT] NVARCHAR(5)
    );
END
GO


-- Creating table for nuacirreg.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nuacirreg')
BEGIN
    CREATE TABLE [nuacirreg] (
     [NUACIRREG] INT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for iacctypduo.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'iacctypduo')
BEGIN
    CREATE TABLE [iacctypduo] (
     [IACCTYPDUO] NVARCHAR(2),
 [IACCTYP] NVARCHAR(1),
 [IACCTYP2] NVARCHAR(1),
 [ACCENTS2] NVARCHAR(2),
 [LINKIFGRAV] NVARCHAR(1),
 [IPACCTYPDU] NVARCHAR(2),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for syntxtopic.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'syntxtopic')
BEGIN
    CREATE TABLE [syntxtopic] (
     [SQLNUM] INT,
 [CONDREQ] NVARCHAR(1),
 [TOPIC] NVARCHAR(50)
    );
END
GO


-- Creating table for BSRELDER.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'bsrelder')
BEGIN
    CREATE TABLE [bsrelder] (
     [SREL] NVARCHAR(5),
 [BSRELDER] NVARCHAR(5),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for imarker.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'imarker')
BEGIN
    CREATE TABLE [imarker] (
     [IMARKER] INT
    );
END
GO


-- Creating table for TOCIDEA.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocidea')
BEGIN
    CREATE TABLE [tocidea] (
     [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [PRK1TOCI] INT
    );
END
GO


-- Creating table for cidnfunc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cidnfunc')
BEGIN
    CREATE TABLE [cidnfunc] (
     [CIDNFUNC] NVARCHAR(1),
 [DNFUNC1] NVARCHAR(1),
 [DNFUNC2] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for moodjust.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'moodjust')
BEGIN
    CREATE TABLE [moodjust] (
     [MOOD] NVARCHAR(1),
 [MOODJUST] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for utf8code.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'utf8code')
BEGIN
    CREATE TABLE [utf8code] (
     [CD1] INT,
 [CD2] INT,
 [CD3] INT,
 [UNICODE] NVARCHAR(4),
 [PREACC] NVARCHAR(3),
 [UTF8] NVARCHAR(3),
 [CR1] NVARCHAR(1),
 [CR2] NVARCHAR(1),
 [CR3] NVARCHAR(1),
 [HX1] NVARCHAR(1),
 [HX2] NVARCHAR(1),
 [HX3] NVARCHAR(1),
 [HX4] NVARCHAR(1),
 [HX5] NVARCHAR(1),
 [HX6] NVARCHAR(1),
 [GCLET] NVARCHAR(1),
 [UPPER] NVARCHAR(1),
 [FINAL] NVARCHAR(1),
 [ACCENT] NVARCHAR(1),
 [BREATHER] NVARCHAR(1),
 [TONIC] NVARCHAR(1),
 [IOTASUB] NVARCHAR(1),
 [DIERESIS] NVARCHAR(1),
 [PRK1U8C] INT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for lexlicenrep.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexlicenrep')
BEGIN
    CREATE TABLE [lexlicenrep] (
     [REPLICEN] NVARCHAR(6),
 [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [REPORT] NVARCHAR(5),
 [LICORD] INT
    );
END
GO


-- Creating table for rephfuncderiv3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rephfuncderiv3')
BEGIN
    CREATE TABLE [rephfuncderiv3] (
     [HCLASS] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [HDFUNC] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [REPHFUNC2] NVARCHAR(1),
 [CNT2] BIGINT,
 [UK1DERIV3] INT
    );
END
GO


-- Creating table for nomclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nomclass')
BEGIN
    CREATE TABLE [nomclass] (
     [NOMCLASS] NVARCHAR(1),
 [NOMCLASNAM] NVARCHAR(20),
 [OPENCLOSE] NVARCHAR(1),
 [PARSED] NVARCHAR(1),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [OSC] NVARCHAR(1)
    );
END
GO


-- Creating table for PAIRNUM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pairnum')
BEGIN
    CREATE TABLE [pairnum] (
     [PAIRNUM] INT,
 [PAIRNAM] NVARCHAR(10),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for ehfuncderiv2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ehfuncderiv2')
BEGIN
    CREATE TABLE [ehfuncderiv2] (
     [ALXCAT] NVARCHAR(1),
 [BLXCAT] NVARCHAR(1),
 [ACLASS] NVARCHAR(1),
 [BCLASS] NVARCHAR(1),
 [ADFUNC] NVARCHAR(1),
 [BDFUNC] NVARCHAR(1),
 [EHFUNC] NVARCHAR(1),
 [MATCHED] NVARCHAR(1),
 [HFUNCPOL2] INT,
 [HFUNCEXCEP] INT,
 [HFUNCNORM] INT,
 [CNT] BIGINT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for sect.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sect')
BEGIN
    CREATE TABLE [sect] (
     [UNIT] INT,
 [SECTINIS] INT,
 [SECT] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for accrul0d.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accrul0d')
BEGIN
    CREATE TABLE [accrul0d] (
     [ACCRUL0D] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [INFLCNT] BIGINT,
 [INFLPCT] INT,
 [GNTCNT] BIGINT,
 [GNTPCT] INT
    );
END
GO


-- Creating table for dproto.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dproto')
BEGIN
    CREATE TABLE [dproto] (
     [DPROTO] NVARCHAR(20),
 [BTYPE] NVARCHAR(2),
 [TRUNK] NVARCHAR(24),
 [SSMPL] NVARCHAR(20),
 [SSUPPER] NVARCHAR(1),
 [DACC] NVARCHAR(2),
 [DDECL] NVARCHAR(1),
 [DPCLAS] NVARCHAR(1),
 [DSMPLART] NVARCHAR(2),
 [SSACC] NVARCHAR(2),
 [SSART] NVARCHAR(2),
 [MSLEMMA] NVARCHAR(20),
 [MSACC] NVARCHAR(2),
 [MSART] NVARCHAR(2),
 [MSDECL] NVARCHAR(1)
    );
END
GO


-- Creating table for period.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'period')
BEGIN
    CREATE TABLE [period] (
     [BK] INT,
 [PERIOD] INT,
 [PERIODCMPL] NVARCHAR(1),
 [CMPL1STDAT] DATE,
 [REFCMPL] NVARCHAR(1)
    );
END
GO


-- Creating table for VVUK.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvuk')
BEGIN
    CREATE TABLE [vvuk] (
     [FILNAM] NVARCHAR(30),
 [COLNAM] NVARCHAR(30),
 [UKNUM] INT
    );
END
GO


-- Creating table for report2_lem_prepcase.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'report2_lem_prepcase')
BEGIN
    CREATE TABLE [report2_lem_prepcase] (
     [REPORT2] NVARCHAR(5),
 [LEMPROFIL] NVARCHAR(23),
 [PREPCASE] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for RTREE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rtree')
BEGIN
    CREATE TABLE [rtree] (
     [ACFPAIR] NVARCHAR(2),
 [DFUNC] NVARCHAR(1),
 [HGREL] NVARCHAR(5),
 [GREL] NVARCHAR(5),
 [REPORT] NVARCHAR(5),
 [RTREDESCR] NVARCHAR(100),
 [RORD] NVARCHAR(9),
 [LEV] INT,
 [HRTREENUM] INT,
 [RTREENUM] INT,
 [FIXEDORD] INT,
 [RTREEORD] NVARCHAR(1),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for FUNCTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'functyp')
BEGIN
    CREATE TABLE [functyp] (
     [FUNCTYP] NVARCHAR(1),
 [FTNAME] NVARCHAR(20),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT
    );
END
GO


-- Creating table for VERBTYPE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'verbtype')
BEGIN
    CREATE TABLE [verbtype] (
     [VERBTYPE1] NVARCHAR(1),
 [VERBTYPE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for negtypreport.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negtypreport')
BEGIN
    CREATE TABLE [negtypreport] (
     [NEGTYP] NVARCHAR(1),
 [RBNEG] NVARCHAR(1),
 [REPORT] NVARCHAR(5),
 [UPFUNC] NVARCHAR(1),
 [FREL] NVARCHAR(2),
 [CNT] BIGINT
    );
END
GO


-- Creating table for uscpair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uscpair')
BEGIN
    CREATE TABLE [uscpair] (
     [USCPAIR] NVARCHAR(4),
 [LXCAT] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [FPAIR] NVARCHAR(2),
 [HLXCAT] NVARCHAR(1),
 [DUSC] NVARCHAR(2),
 [HUSC] NVARCHAR(2),
 [CNT] BIGINT,
 [ROWORD3] INT,
 [PCT] INT,
 [USCTYP] NVARCHAR(1),
 [HUSCTYP] NVARCHAR(1),
 [FRAGMENT] NVARCHAR(1)
    );
END
GO


-- Creating table for drgoals.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'drgoals')
BEGIN
    CREATE TABLE [drgoals] (
     [GOALNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [GOAL] NVARCHAR(100)
    );
END
GO


-- Creating table for complementary.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'complementary')
BEGIN
    CREATE TABLE [complementary] (
     [HCADJUNCT] INT,
 [GNTNUM] INT,
 [COMPLEMTYP] NVARCHAR(1),
 [PRK1COMPL] INT
    );
END
GO


-- Creating table for anclins.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'anclins')
BEGIN
    CREATE TABLE [anclins] (
     [ANCLIN] INT,
 [ANCPAIR] INT,
 [FKEY1COL] INT,
 [PRK1ANCLIN] INT
    );
END
GO


-- Creating table for vvatyppair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvatyppair')
BEGIN
    CREATE TABLE [vvatyppair] (
     [VVATYPPAIR] NVARCHAR(6),
 [VVFCOLTYPA] NVARCHAR(3),
 [VVFCOLTYPE] NVARCHAR(3),
 [ACOLTYPE] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for hierpair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hierpair')
BEGIN
    CREATE TABLE [hierpair] (
     [GNTNUM2] INT,
 [GNTNUM] INT,
 [SUBGNTNUM2] INT,
 [SUBGNTNUM] INT,
 [STRUCRN] INT,
 [RELRANK] INT,
 [PRK1HIERP] INT
    );
END
GO


-- Creating table for MENSIGNED.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mensigned')
BEGIN
    CREATE TABLE [mensigned] (
     [MENCNST] NVARCHAR(1),
 [MENSIGNED] INT,
 [MENSIGN] INT,
 [MENGRP] INT,
 [AOX] NVARCHAR(1),
 [MDX] NVARCHAR(1),
 [ROWORD3] INT
    );
END
GO


-- Creating table for EPAGE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'epage')
BEGIN
    CREATE TABLE [epage] (
     [DESCRIP1] NVARCHAR(120),
 [PER] NVARCHAR(50),
 [COMMENT] NVARCHAR(MAX),
 [PRK1EPAGE] INT
    );
END
GO


-- Creating table for entity.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'entity')
BEGIN
    CREATE TABLE [entity] (
     [ENTNUM] INT,
 [ENTTYPNUM] INT,
 [ENTNAME] NVARCHAR(40),
 [COMMENT] NVARCHAR(MAX),
 [ENTDESCR] NVARCHAR(120)
    );
END
GO


-- Creating table for ssmpl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ssmpl')
BEGIN
    CREATE TABLE [ssmpl] (
     [SSLEMMA] NVARCHAR(26),
 [SSART] NVARCHAR(4),
 [SSLXCLASS] NVARCHAR(1),
 [MSCJUGA] NVARCHAR(3),
 [MSCJUGB] NVARCHAR(3),
 [SSLXDECL1] NVARCHAR(2),
 [SSLXDECL2] NVARCHAR(2),
 [SSUPPLET] NVARCHAR(1),
 [MID2ONLY] NVARCHAR(1),
 [UK1SSMPL] INT,
 [UK1PI] INT
    );
END
GO


-- Creating table for redundcol.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'redundcol')
BEGIN
    CREATE TABLE [redundcol] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PUK] NVARCHAR(10),
 [PCOLNAM] NVARCHAR(10),
 [FORK] INT,
 [INHERTYP2] NVARCHAR(1),
 [ERRCNT] BIGINT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for refcode.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refcode')
BEGIN
    CREATE TABLE [refcode] (
     [REFCODE] INT,
 [COMMENT] NVARCHAR(100),
 [COMMENT2] NVARCHAR(MAX)
    );
END
GO


-- Creating table for negmorul.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negmorul')
BEGIN
    CREATE TABLE [negmorul] (
     [NEGMORUL] NVARCHAR(1),
 [SQLNUM] INT,
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for QDACCRUL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qdaccrul')
BEGIN
    CREATE TABLE [qdaccrul] (
     [QDACCRUL0] NVARCHAR(1),
 [QDACCRUL] INT,
 [QDCACCTYP] NVARCHAR(1),
 [ISOSYL] NVARCHAR(1),
 [ISOMORPHIC] BIT,
 [DESCRIP] NVARCHAR(120),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for errsummar.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'errsummar')
BEGIN
    CREATE TABLE [errsummar] (
     [TBL] NVARCHAR(50),
 [CNT] BIGINT,
 [SQLNUM] INT,
 [CALLPGM] INT
    );
END
GO


-- Creating table for adjtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'adjtyp')
BEGIN
    CREATE TABLE [adjtyp] (
     [ADJTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for GEND.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gend')
BEGIN
    CREATE TABLE [gend] (
     [GEND] NVARCHAR(1),
 [GNAME] NVARCHAR(10),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for PRESAORDIF.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'presaordif')
BEGIN
    CREATE TABLE [presaordif] (
     [PRESAORDIF] NVARCHAR(2),
 [PSTEM1] NVARCHAR(1),
 [PSTEM3] NVARCHAR(1),
 [MSVTYP] NVARCHAR(3),
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [MSVSTEMIW] NVARCHAR(3)
    );
END
GO


-- Creating table for NONDEFAULT_IHUS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nondefault_ihus')
BEGIN
    CREATE TABLE [nondefault_ihus] (
     [IHFUNC] NVARCHAR(1),
 [HLXCAT] NVARCHAR(1),
 [ACFPAIR] NVARCHAR(2),
 [GREL] NVARCHAR(5),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for aphtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphtyp')
BEGIN
    CREATE TABLE [aphtyp] (
     [APHTYP] NVARCHAR(4),
 [CNT] BIGINT,
 [APHMPOSSTR] NVARCHAR(4),
 [APHMTYPSTR] NVARCHAR(4),
 [ROWORD] INT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for ukdecode.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ukdecode')
BEGIN
    CREATE TABLE [ukdecode] (
     [COLNAM_A] NVARCHAR(30),
 [FILNAM] NVARCHAR(30),
 [UKNUM] INT,
 [COLNAM_B] NVARCHAR(30),
 [CNT] BIGINT,
 [UKWHERE] NVARCHAR(100),
 [UKTYP] NVARCHAR(1),
 [UKCOLS] NVARCHAR(70),
 [DECODE] NVARCHAR(30)
    );
END
GO


-- Creating table for LEXEMEV.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexemev')
BEGIN
    CREATE TABLE [lexemev] (
     [LEMMA] NVARCHAR(26),
 [UK1LEX] INT,
 [VERBTYPE] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [SSLEMMA] NVARCHAR(26),
 [TRANSITPCT] INT,
 [GENOBPCT] INT,
 [TOTCODED] INT,
 [PCTCMPL] INT,
 [CNT] BIGINT,
 [CMPLCNT] BIGINT,
 [VOICA] INT,
 [VOICM] INT,
 [VOICMWO2] INT,
 [VOICP] INT,
 [LEXART] NVARCHAR(4),
 [LEMVOIC] NVARCHAR(1),
 [LEMVOIC2] NVARCHAR(1),
 [LINKV] NVARCHAR(1),
 [UK1LEXV] INT,
 [PERSUBJ] NVARCHAR(1),
 [BITRANSLEM] BIT,
 [PASSIDDO] BIT,
 [DISCTYP1] NVARCHAR(1),
 [DISCLEM] BIT
    );
END
GO


-- Creating table for exrul.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'exrul')
BEGIN
    CREATE TABLE [exrul] (
     [EXRUL] INT,
 [EXRULO] NVARCHAR(1),
 [EXRULNAM] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [SQLNUM] INT
    );
END
GO


-- Creating table for lxrepdtrm2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxrepdtrm2')
BEGIN
    CREATE TABLE [lxrepdtrm2] (
     [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [REPSET] NVARCHAR(5),
 [LXDTRMTYP] INT,
 [LXDTRMTYP2] INT
    );
END
GO


-- Creating table for outlab.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'outlab')
BEGIN
    CREATE TABLE [outlab] (
     [OUTLAB] INT,
 [DESCRNU] NVARCHAR(80)
    );
END
GO


-- Creating table for cnstrow_cnstgrp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrow_cnstgrp')
BEGIN
    CREATE TABLE [cnstrow_cnstgrp] (
     [CNSTROW] INT,
 [BKCHAPVERS] NVARCHAR(7),
 [CNSTGRP] INT,
 [PRIMCNST] BIT,
 [SENP] INT,
 [IS] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for POSITIVE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'positive')
BEGIN
    CREATE TABLE [positive] (
     [POSITIVE] NVARCHAR(26)
    );
END
GO


-- Creating table for ptcsmpl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ptcsmpl')
BEGIN
    CREATE TABLE [ptcsmpl] (
     [PTCMSLEMMA] NVARCHAR(26),
 [BTYPE] NVARCHAR(2),
 [TRUNK] NVARCHAR(22),
 [MART] NVARCHAR(4),
 [PPART] NVARCHAR(1),
 [SUBDECL3G] NVARCHAR(2),
 [CJUG] NVARCHAR(1),
 [PPMSLEMMA] NVARCHAR(26),
 [PTCDOMAIN] NVARCHAR(3),
 [UK1PPSMPL] INT,
 [UK1PTCSMPL] INT,
 [UK1PI] INT,
 [UK1BTYPDCL] INT
    );
END
GO


-- Creating table for report.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'report')
BEGIN
    CREATE TABLE [report] (
     [REPORT] NVARCHAR(5),
 [REPORT2] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [RCASE] NVARCHAR(1),
 [ARTIC] NVARCHAR(1),
 [ARTICP] NVARCHAR(1),
 [SARTIC] NVARCHAR(1),
 [SARTICP] NVARCHAR(1),
 [ORD] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [REPHFUNC] NVARCHAR(1),
 [GREL2] NVARCHAR(5),
 [GREL] NVARCHAR(5),
 [ACFPAIR] NVARCHAR(2),
 [SCLAUSTYP] NVARCHAR(5),
 [SLINKV] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [KAIREP] NVARCHAR(5),
 [GRACHAN] NVARCHAR(1),
 [OVERNUM] INT,
 [FRCLAUSTYP] NVARCHAR(4),
 [ADJTYP] NVARCHAR(1),
 [GREL1] NVARCHAR(5),
 [HGREL] NVARCHAR(5),
 [ACDFUNC] NVARCHAR(1),
 [REFADVSW] NVARCHAR(1),
 [REQSEMFUNC] NVARCHAR(1),
 [REQPNSJUST] NVARCHAR(1),
 [JUSTTYP] INT,
 [SCONJUNCT] NVARCHAR(1),
 [RL] NVARCHAR(1),
 [SDFUNC] NVARCHAR(1),
 [SDFUNCNOT] NVARCHAR(1),
 [COORDADV] NVARCHAR(1),
 [BOBLIQ] NVARCHAR(1),
 [DECLADV] NVARCHAR(1),
 [UNITARYV] BIT,
 [SAMESUBJ] BIT,
 [NOCMPLSIB] BIT,
 [NOSUBJA] BIT,
 [ELLIPTCNST] BIT,
 [SUBJAO] NVARCHAR(1),
 [SOLRCLASS] NVARCHAR(1),
 [SOLPARSTYP] NVARCHAR(1),
 [PREDTYP] NVARCHAR(2),
 [NEGELLIP] NVARCHAR(1),
 [SOLHCLASS] NVARCHAR(1),
 [SOLHLXCAT] NVARCHAR(1),
 [SOLRLEMMA] NVARCHAR(26),
 [REQCNST] NVARCHAR(1),
 [FPAIR] NVARCHAR(2),
 [ROWORD3] INT,
 [ICNT] INT,
 [SFCNT] INT,
 [SNCNT] INT,
 [SNVCNT] INT,
 [INF] NVARCHAR(1),
 [INFREPORT] NVARCHAR(5),
 [SPCNT] INT,
 [RFCNT] INT,
 [RNCNT] INT,
 [RNVCNT] INT,
 [RPCNT] INT,
 [APHMTYPPOS] NVARCHAR(1),
 [RDISCOURS] NVARCHAR(1),
 [TRUPAS] NVARCHAR(1),
 [RREPDER] NVARCHAR(MAX),
 [RREPDERSQL] NVARCHAR(MAX),
 [RREPDERSEM] BIT,
 [RREPDEREX] NVARCHAR(MAX),
 [RREPDERABS] NVARCHAR(MAX)
    );
END
GO


-- Creating table for grel1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'grel1')
BEGIN
    CREATE TABLE [grel1] (
     [GREL1] NVARCHAR(5),
 [DESCR] NVARCHAR(80),
 [ACDFUNC] NVARCHAR(1),
 [XHFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for RDT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rdt')
BEGIN
    CREATE TABLE [rdt] (
     [REPORT] NVARCHAR(5),
 [RDTID] INT,
 [PRK1RDT] INT
    );
END
GO


-- Creating table for conjunct.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'conjunct')
BEGIN
    CREATE TABLE [conjunct] (
     [GNTNUM] INT,
 [KAIGRP] INT,
 [ASYND] NVARCHAR(1),
 [CONJTYP2] NVARCHAR(1),
 [GNTNUMK] INT,
 [CONJNEG] NVARCHAR(1),
 [GNTNUMN] INT,
 [NEGJUNCT] NVARCHAR(1),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ELDECL_PARS_TERMIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldecl_pars_termin')
BEGIN
    CREATE TABLE [eldecl_pars_termin] (
     [ELDECL] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [NUMB] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [TERMIN] NVARCHAR(12),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1EPT] INT,
 [UK1SUBDT] INT,
 [MLXDECLGND] INT
    );
END
GO


-- Creating table for vvcoltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvcoltyp')
BEGIN
    CREATE TABLE [vvcoltyp] (
     [VVCOLTYP] NVARCHAR(2),
 [VVTYPE] NVARCHAR(1),
 [COLTYP] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for dualfkeym.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dualfkeym')
BEGIN
    CREATE TABLE [dualfkeym] (
     [FILNAM] NVARCHAR(20),
 [FK] NVARCHAR(10),
 [COLNAM] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [PCOLNAM] NVARCHAR(10),
 [UKCOLS] NVARCHAR(100),
 [UK1DUALFK] INT,
 [PRK12FK] INT
    );
END
GO


-- Creating table for FRCLAUSTYP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'frclaustyp')
BEGIN
    CREATE TABLE [frclaustyp] (
     [FRCLAUSTYP] NVARCHAR(4),
 [CNT] BIGINT,
 [DESCR] NVARCHAR(80),
 [ROWORD] INT
    );
END
GO


-- Creating table for CJUGPPARTHDWD.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cjugpparthdwd')
BEGIN
    CREATE TABLE [cjugpparthdwd] (
     [LEMPROFIL] NVARCHAR(23),
 [CJUG] NVARCHAR(1),
 [PPART] NVARCHAR(1),
 [PPARTHDWD] NVARCHAR(20),
 [CNT] BIGINT
    );
END
GO


-- Creating table for otherels.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'otherels')
BEGIN
    CREATE TABLE [otherels] (
     [GNTNUM] INT,
 [REPORT] NVARCHAR(5),
 [SUBGNTNUM] INT,
 [OTHERELTYP] NVARCHAR(1),
 [PRK1TRANSV] INT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for cfilfkeynum.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cfilfkeynum')
BEGIN
    CREATE TABLE [cfilfkeynum] (
     [CFILNAM] NVARCHAR(20),
 [FKEYNUM] INT,
 [PFILNAM] NVARCHAR(20),
 [UKNUM] INT,
 [UK1UK] INT,
 [UK1CFILFK] INT,
 [PARING] NVARCHAR(1),
 [ERRCNT] INT,
 [WERRCNT] INT,
 [FKEYSQL] NVARCHAR(MAX),
 [WEEDSQL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for LINKTYP5S.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'linktyp5s')
BEGIN
    CREATE TABLE [linktyp5s] (
     [LINKTYP5S] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for caraptyp7s.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'caraptyp7s')
BEGIN
    CREATE TABLE [caraptyp7s] (
     [CARAPTYP7S] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for LEXDIF.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lexdif')
BEGIN
    CREATE TABLE [lexdif] (
     [CONTRAST] NVARCHAR(1),
 [LEXDIF] NVARCHAR(2),
 [LDESCR] NVARCHAR(40),
 [LEMPROFILS] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ACCCLASDET.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accclasdet')
BEGIN
    CREATE TABLE [accclasdet] (
     [ACCCLASS] INT,
 [DCOLNAM1] NVARCHAR(10),
 [PRK1ACDET] INT
    );
END
GO


-- Creating table for gamenu2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu2')
BEGIN
    CREATE TABLE [gamenu2] (
     [MODRULNUM2] INT,
 [MODRULDESC] NVARCHAR(100),
 [SQLNUM] INT,
 [CNT] BIGINT,
 [EXCEP] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for CORREL_3VERB_CLASSIF.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'correl_3verb_classif')
BEGIN
    CREATE TABLE [correl_3verb_classif] (
     [MSVSTEMIW] NVARCHAR(3),
 [PRESAORDIF] NVARCHAR(2),
 [MSCJUG] NVARCHAR(3),
 [MSSMPCNT] BIGINT,
 [OCCUR] BIGINT,
 [CORREL] DECIMAL,
 [PRIM] BIT,
 [PRK1C3VC] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for isn.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'isn')
BEGIN
    CREATE TABLE [isn] (
     [DRSEN] INT,
 [ISN] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for TOCFCOLSQL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfcolsql')
BEGIN
    CREATE TABLE [tocfcolsql] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [DESCR] NVARCHAR(80),
 [TOCCNTSQL] NVARCHAR(MAX),
 [PFILNAM] NVARCHAR(20),
 [PCOLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for tbl447.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tbl447')
BEGIN
    CREATE TABLE [tbl447] (
     [DNROLE] NVARCHAR(1),
 [UPROLE] NVARCHAR(1),
 [FPROFIL] NVARCHAR(3),
 [DNCAT] NVARCHAR(1),
 [DNFUNC] NVARCHAR(1),
 [UPFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [MIN_REPORT] NVARCHAR(5),
 [MAX_REPORT] NVARCHAR(5)
    );
END
GO


-- Creating table for vvacoltype.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvacoltype')
BEGIN
    CREATE TABLE [vvacoltype] (
     [VVACOLTYPE] NVARCHAR(2),
 [VVTYPE] NVARCHAR(1),
 [ACOLTYPE] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [FKTYP] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for discstruhd.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'discstruhd')
BEGIN
    CREATE TABLE [discstruhd] (
     [DISCSTRUHD] INT,
 [DISCTYP] NVARCHAR(1),
 [DISCTYP2] NVARCHAR(1)
    );
END
GO


-- Creating table for hfuncderiv3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'hfuncderiv3')
BEGIN
    CREATE TABLE [hfuncderiv3] (
     [HCLASS] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [HDFUNC] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [DCHFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [HFUNC2] NVARCHAR(1),
 [UK1DERIV3] INT,
 [CNT2] BIGINT
    );
END
GO


-- Creating table for pstem3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pstem3')
BEGIN
    CREATE TABLE [pstem3] (
     [PSTEM3] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [MSAORISTYP] NVARCHAR(2),
 [ROWORD] INT
    );
END
GO


-- Creating table for SUBSYSTFCOLNAM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subsystfcolnam')
BEGIN
    CREATE TABLE [subsystfcolnam] (
     [SUBSYST] NVARCHAR(1),
 [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [FCOLNUM] INT,
 [PRK1SBFC] INT
    );
END
GO


-- Creating table for alias.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'alias')
BEGIN
    CREATE TABLE [alias] (
     [VVPALIAS] NVARCHAR(10),
 [COLNAM] NVARCHAR(10)
    );
END
GO


-- Creating table for infoutline.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'infoutline')
BEGIN
    CREATE TABLE [infoutline] (
     [REPORT] NVARCHAR(5),
 [TYP] INT,
 [TYP2] INT,
 [DESCR] NVARCHAR(40),
 [DESCR2] NVARCHAR(70),
 [DNFUNC1] NVARCHAR(1),
 [UPFUNC1] NVARCHAR(1),
 [RCHAN1] NVARCHAR(1),
 [CNT1] BIGINT,
 [ART1] NVARCHAR(1),
 [CASE1] NVARCHAR(3)
    );
END
GO


-- Creating table for extension.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'extension')
BEGIN
    CREATE TABLE [extension] (
     [FILNAM] NVARCHAR(20),
 [UKFK] NVARCHAR(10),
 [PFILNAM] NVARCHAR(20),
 [UKNUM] INT,
 [UKWHERE] NVARCHAR(100),
 [VVTYPE] NVARCHAR(1)
    );
END
GO


-- Creating table for clasclass.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clasclass')
BEGIN
    CREATE TABLE [clasclass] (
     [CLASCLASS] NVARCHAR(1),
 [CLSCLASNAM] NVARCHAR(20),
 [THRAXCLASS] NVARCHAR(1),
 [LATCLASS] NVARCHAR(1),
 [GRAMCLAS] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for TERM_COMPARISON.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'term_comparison')
BEGIN
    CREATE TABLE [term_comparison] (
     [TERMS] NVARCHAR(100),
 [COMMENT] NVARCHAR(MAX),
 [PRK1TRMC] INT
    );
END
GO


-- Creating table for refrel.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'refrel')
BEGIN
    CREATE TABLE [refrel] (
     [REFREL] NVARCHAR(5),
 [DESCRIP] NVARCHAR(120),
 [STAGE] INT,
 [STAGENAM] NVARCHAR(16),
 [SEP] NVARCHAR(1),
 [ANACLASS] NVARCHAR(1),
 [SRCCLASS] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [PCTINGCVER] DECIMAL(4,1),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for colnam.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'colnam')
BEGIN
    CREATE TABLE [colnam] (
     [COLNAM] NVARCHAR(10),
 [SHORTCNAM] NVARCHAR(28),
 [COLTYP] NVARCHAR(1),
 [COLWID] INT,
 [LONGNAME] NVARCHAR(80),
 [VVTYPE] NVARCHAR(1),
 [ACOLTYPE] NVARCHAR(1),
 [COLTYP2] NVARCHAR(1),
 [DENS] BIT,
 [FCNUM] INT,
 [FCHDCOL] BIT,
 [VVRLABLTYP] NVARCHAR(1),
 [IMPORT] INT,
 [OBSOLESC] BIT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [DELSTAT] NVARCHAR(1),
 [CC] INT,
 [VVSOURCFIL] NVARCHAR(20),
 [VVPALIAS] NVARCHAR(10),
 [VVPAFILNAM] NVARCHAR(20),
 [VVCCFILNAM] NVARCHAR(20),
 [VVQALIAS] NVARCHAR(10),
 [PDESFILNAM] NVARCHAR(20),
 [PDESLEV] INT,
 [PDESTYP] NVARCHAR(1),
 [RLABLFIL] NVARCHAR(20),
 [RLABLCOL] NVARCHAR(10),
 [RLABLSQL] NVARCHAR(MAX),
 [UKNUM] INT,
 [MX] INT,
 [GNTSCOPE] NVARCHAR(1),
 [SELFJOIN] BIT
    );
END
GO


-- Creating table for BACK_SUBDECL3G.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'back_subdecl3g')
BEGIN
    CREATE TABLE [back_subdecl3g] (
     [SUBDECL3G] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [CNT] BIGINT,
 [BTYPE] NVARCHAR(2),
 [BACKDOMAIN] NVARCHAR(1),
 [BACK] NVARCHAR(10),
 [BACKEXCEP] NVARCHAR(1)
    );
END
GO


-- Creating table for pars7.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pars7')
BEGIN
    CREATE TABLE [pars7] (
     [PARSREAD] NVARCHAR(6),
 [PARS7] NVARCHAR(7),
 [PARS7CLASM] NVARCHAR(30),
 [PARS7TV] NVARCHAR(20),
 [PARS7GNPC] NVARCHAR(45),
 [PARS7PN] NVARCHAR(25),
 [PARS7GC] NVARCHAR(20),
 [CNT] BIGINT,
 [PCT] INT,
 [PARSORD] NVARCHAR(8),
 [PPART] NVARCHAR(1),
 [PARSCLASS] NVARCHAR(1),
 [TENS] NVARCHAR(1),
 [VOIC] NVARCHAR(1),
 [TV] NVARCHAR(2),
 [MOOD] NVARCHAR(1),
 [PERS] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [GEND] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [PTCDOMAIN] NVARCHAR(3)
    );
END
GO


-- Creating table for senp2just.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'senp2just')
BEGIN
    CREATE TABLE [senp2just] (
     [SENP2JUST] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for LOGOSOT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'logosot')
BEGIN
    CREATE TABLE [logosot] (
     [DESCRIP] NVARCHAR(120),
 [COMMENT] NVARCHAR(MAX),
 [RESOURSE] NVARCHAR(10),
 [BKCHAPVERS] NVARCHAR(7),
 [HOWBAD] INT,
 [LOTYP] NVARCHAR(5),
 [PRK1LOGOST] INT
    );
END
GO


-- Creating table for astyp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'astyp2')
BEGIN
    CREATE TABLE [astyp2] (
     [ASTYP2] NVARCHAR(4),
 [ASTYP1] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT,
 [ASMPOSSTR2] NVARCHAR(4)
    );
END
GO


-- Creating table for gntnumcomment.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntnumcomment')
BEGIN
    CREATE TABLE [gntnumcomment] (
     [BKCHAPVERS] NVARCHAR(7),
 [GNTNUM] INT,
 [ELLIPS] NVARCHAR(1),
 [NEGMO] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for isubpos.dbf

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'isubpos')
BEGIN
    CREATE TABLE [isubpos] (
     [ISUBPOS] NVARCHAR(1),
 [NPOS] INT
    );
END
GO


-- Creating table for prgtxt.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'prgtxt')
BEGIN
    CREATE TABLE [prgtxt] (
     [FILNAM] NVARCHAR(25),
 [SYSTM] NVARCHAR(20),
 [FIL] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ATTRSCALE.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'attrscale')
BEGIN
    CREATE TABLE [attrscale] (
     [ATTRSCALE] INT,
 [ATSDESCR] NVARCHAR(120),
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for fcorganizoutlin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'fcorganizoutlin')
BEGIN
    CREATE TABLE [fcorganizoutlin] (
     [FCDESCR] NVARCHAR(123),
 [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [FCNUM] INT,
 [HFCNUM] INT,
 [ORDFACTOR] NVARCHAR(9),
 [LEV] INT,
 [RELORD] INT,
 [PRK1FCO] INT,
 [FCTYP] NVARCHAR(50)
    );
END
GO


-- Creating table for INFLMORPH2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inflmorph2')
BEGIN
    CREATE TABLE [inflmorph2] (
     [MWORD] NVARCHAR(26),
 [MWORDU] NVARCHAR(42),
 [BREATHER] NVARCHAR(1),
 [BREATHPOS] INT,
 [ACCENT] NVARCHAR(1),
 [ACC1POS] INT,
 [UPPER] NVARCHAR(1),
 [DIERVOWL] NVARCHAR(1),
 [DIERPOS] INT,
 [IOTASVOWL1] NVARCHAR(1),
 [IOTASPOS1] INT,
 [IOTASVOWL2] NVARCHAR(1),
 [IOTASPOS2] INT,
 [ACC2POS] INT,
 [CRASIS] INT,
 [ELISION] INT,
 [CACCTYP] NVARCHAR(1),
 [ORIGSPEL] NVARCHAR(20),
 [WLEN] INT,
 [SYLCNT] INT,
 [STCNTX] NVARCHAR(1)
    );
END
GO


-- Creating table for asciimorph.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asciimorph')
BEGIN
    CREATE TABLE [asciimorph] (
     [LEMMATYPE] NVARCHAR(15),
 [LEMMATYP2] NVARCHAR(10),
 [ASCIIWORD] NVARCHAR(10),
 [UTF8WORD] NVARCHAR(10),
 [ACCPOS1] NVARCHAR(MAX),
 [ACCTYP1] NVARCHAR(MAX),
 [DIERESIS1] NVARCHAR(MAX),
 [BREETHER] NVARCHAR(MAX),
 [ACCPOS2] NVARCHAR(MAX),
 [ACCTYP2] NVARCHAR(MAX),
 [IOTASUB1] NVARCHAR(MAX),
 [IOTASUB2] NVARCHAR(MAX),
 [UPPER] NVARCHAR(10)
    );
END
GO


-- Creating table for vvtypeacoltypefiluk.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'vvtypeacoltypefiluk')
BEGIN
    CREATE TABLE [vvtypeacoltypefiluk] (
     [VVTYPE] NVARCHAR(1),
 [FILUK] NVARCHAR(1),
 [ACOLTYPE] NVARCHAR(1),
 [FCKEYTYP] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for gntstru.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gntstru')
BEGIN
    CREATE TABLE [gntstru] (
     [COLNAM] NVARCHAR(10),
 [COLTYP] NVARCHAR(1),
 [COLWID] INT,
 [COLORD] INT
    );
END
GO


-- Creating table for cnstrows.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrows')
BEGIN
    CREATE TABLE [cnstrows] (
     [CNSTROW] INT,
 [CNSTNUM] INT,
 [DESCR] NVARCHAR(80)
    );
END
GO


-- Creating table for msaoristyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'msaoristyp')
BEGIN
    CREATE TABLE [msaoristyp] (
     [MSAORISTYP] NVARCHAR(2),
 [AORISTTYP] NVARCHAR(1),
 [SIGMATIC3] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [ROWORD] INT
    );
END
GO


-- Creating table for distrib.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'distrib')
BEGIN
    CREATE TABLE [distrib] (
     [DISTRIB] NVARCHAR(50),
 [DISTNAME] NVARCHAR(100),
 [COMMENT] NVARCHAR(MAX),
 [COMMENT2] NVARCHAR(MAX),
 [DISTRIBTYP] NVARCHAR(1),
 [PRK1DIST] INT
    );
END
GO


-- Creating table for NAMESEARCH.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'namesearch')
BEGIN
    CREATE TABLE [namesearch] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX),
 [FCOLNUM] INT,
 [NAMEKEY] INT
    );
END
GO


-- Creating table for gamenu3.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu3')
BEGIN
    CREATE TABLE [gamenu3] (
     [MODRULNUM2] INT,
 [MODRULDESC] NVARCHAR(80),
 [CNT] BIGINT,
 [EXCEP] INT,
 [GENDEXCEP1] NVARCHAR(1),
 [ROWORD] INT
    );
END
GO


-- Creating table for NSTREAS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nstreas')
BEGIN
    CREATE TABLE [nstreas] (
     [NSTREAS] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [STDM] NVARCHAR(1),
 [TERMEXCEP] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for lemprofil.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lemprofil')
BEGIN
    CREATE TABLE [lemprofil] (
     [LEMPROFIL] NVARCHAR(23),
 [LEMMA] NVARCHAR(23),
 [CNT] BIGINT,
 [UPPER] NVARCHAR(1),
 [EMPT] INT
    );
END
GO


-- Creating table for SUBDECL3G_TERMIN.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g_termin')
BEGIN
    CREATE TABLE [subdecl3g_termin] (
     [SUBDECL3G] NVARCHAR(2),
 [GEND] NVARCHAR(1),
 [NUMB] NVARCHAR(1),
 [CASE] NVARCHAR(1),
 [TERMEXCEP] NVARCHAR(1),
 [SUBDECL] NVARCHAR(2),
 [TERMIN] NVARCHAR(12),
 [SUBDECL3GN] NVARCHAR(3),
 [SUBDECL3GT] NVARCHAR(6),
 [CNT] BIGINT,
 [PCT] INT,
 [UK1SUBDT] INT,
 [ROWORD3] INT
    );
END
GO


-- Creating table for REPRESOL2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'represol2')
BEGIN
    CREATE TABLE [represol2] (
     [REPRESOL] INT,
 [REPRESOL2] INT,
 [DESCR] NVARCHAR(80),
 [ACFPAIR] NVARCHAR(2),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for jstudy.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'jstudy')
BEGIN
    CREATE TABLE [jstudy] (
     [VERSE] NVARCHAR(7),
 [TYP] NVARCHAR(20),
 [RECNUM] INT,
 [REPORT] NVARCHAR(5),
 [COMPLEMENT] NVARCHAR(30),
 [CCLASS] NVARCHAR(1),
 [HDWD] NVARCHAR(23),
 [HCLASS] NVARCHAR(1),
 [HREPORT] NVARCHAR(5),
 [COMPARATIV] NVARCHAR(23),
 [RCLASS] NVARCHAR(1),
 [RREPORT] NVARCHAR(5),
 [R2HDWD] NVARCHAR(23),
 [R2REPORT] NVARCHAR(5)
    );
END
GO


-- Creating table for ppt.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppt')
BEGIN
    CREATE TABLE [ppt] (
     [PPT] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT
    );
END
GO


-- Creating table for aphmtyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'aphmtyp')
BEGIN
    CREATE TABLE [aphmtyp] (
     [APHMTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ACDFUNC] NVARCHAR(1),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for lxprefix.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxprefix')
BEGIN
    CREATE TABLE [lxprefix] (
     [LXPREFIX] NVARCHAR(12)
    );
END
GO


-- Creating table for pcflins.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pcflins')
BEGIN
    CREATE TABLE [pcflins] (
     [PCFLIN] INT,
 [PCFLINORD] INT,
 [FKEY1COL] INT
    );
END
GO


-- Creating table for ACCSYLSHFT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'accsylshft')
BEGIN
    CREATE TABLE [accsylshft] (
     [ACCCAT] INT,
 [ACCSYLSHFT] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [ISOSYL] NVARCHAR(1),
 [SHIFT] INT,
 [RETENT] BIT,
 [RECES2] NVARCHAR(1),
 [CNT] BIGINT,
 [PCT] INT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT
    );
END
GO


-- Creating table for gamenu1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu1')
BEGIN
    CREATE TABLE [gamenu1] (
     [MODRULNUM2] INT,
 [MODRULDESC] NVARCHAR(80),
 [CNT] BIGINT,
 [EXCEP] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for lxdtrmtyp2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'lxdtrmtyp2')
BEGIN
    CREATE TABLE [lxdtrmtyp2] (
     [LXDTRMTYP] INT,
 [REPSET] NVARCHAR(5),
 [MANYONE] NVARCHAR(1),
 [CNT] BIGINT,
 [UK1LXDTRM2] INT
    );
END
GO


-- Creating table for cnstrow_cnstnum.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstrow_cnstnum')
BEGIN
    CREATE TABLE [cnstrow_cnstnum] (
     [CNSTROW] INT,
 [CNSTNUM] INT,
 [PRK1CNSTRO] INT
    );
END
GO


-- Creating table for STUDIES2.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'studies2')
BEGIN
    CREATE TABLE [studies2] (
     [STUDY2] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [SQL] NVARCHAR(MAX),
 [PRK1STUD2] INT
    );
END
GO


-- Creating table for cnstnumm.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstnumm')
BEGIN
    CREATE TABLE [cnstnumm] (
     [CNSTTYP] NVARCHAR(1),
 [CNSTSECT] INT,
 [CNSTNUMM] INT,
 [CNSTMSQL] NVARCHAR(MAX),
 [CNSTMSQLO] NVARCHAR(MAX),
 [CNSTMTYP] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [REVNEG] BIT,
 [ROWORD] INT
    );
END
GO


-- Creating table for eldecl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'eldecl')
BEGIN
    CREATE TABLE [eldecl] (
     [ELDECL] NVARCHAR(2),
 [LXDECL] NVARCHAR(1),
 [DESCR] NVARCHAR(80),
 [DECLLIST] NVARCHAR(40),
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for augtrunk.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'augtrunk')
BEGIN
    CREATE TABLE [augtrunk] (
     [PPMLEMMA] NVARCHAR(26),
 [PPART] NVARCHAR(1),
 [TRUNK] NVARCHAR(22),
 [AUG] NVARCHAR(1),
 [AUG1] NVARCHAR(5),
 [AUG2] NVARCHAR(7),
 [AUGEXCEP] NVARCHAR(1),
 [SECAUG] NVARCHAR(1),
 [TRUNKEXCEP] NVARCHAR(1),
 [MLEMMA] NVARCHAR(26),
 [MART] NVARCHAR(4),
 [UK1MLEX] INT,
 [UK1PPSUB] INT,
 [UK1AUGT] INT,
 [UK1AUG] INT
    );
END
GO


-- Creating table for negrel.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'negrel')
BEGIN
    CREATE TABLE [negrel] (
     [GNTNUM] INT,
 [NEGRELTYP] NVARCHAR(1),
 [NEGHD] INT,
 [NEGRELTYP2] NVARCHAR(1),
 [PRK1NEGREL] INT,
 [NEGEXTRA] BIT
    );
END
GO


-- Creating table for SYSTCOL.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'systcol')
BEGIN
    CREATE TABLE [systcol] (
     [SYSTCOL] NVARCHAR(10),
 [DESCR] NVARCHAR(80),
 [COLTOPIC] NVARCHAR(1),
 [CNT] BIGINT,
 [COMMENT] NVARCHAR(MAX),
 [ROWORD3] INT
    );
END
GO


-- Creating table for STRUCSTATS.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'strucstats')
BEGIN
    CREATE TABLE [strucstats] (
     [GNTNUM] INT,
 [MNREC2] INT,
 [MXREC2] INT,
 [STRUCSIZ] INT,
 [SCTPATTERN] NVARCHAR(7),
 [SGAPJUST] INT,
 [HIER] NVARCHAR(160),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for ppsmpl.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ppsmpl')
BEGIN
    CREATE TABLE [ppsmpl] (
     [MSLEMMA] NVARCHAR(26),
 [PPART] NVARCHAR(1),
 [PTRUNK] NVARCHAR(22),
 [CJUG] NVARCHAR(1),
 [PPMSLEMMA] NVARCHAR(26),
 [PPVSTEM] NVARCHAR(22),
 [PPSTEMTYP] NVARCHAR(1),
 [ABLAUT] NVARCHAR(1),
 [REDUPLIC] NVARCHAR(1),
 [ROOT] NVARCHAR(22),
 [STEMLEN] NVARCHAR(1),
 [IE456NELID] NVARCHAR(1),
 [UK1PPSMPL] INT,
 [UK1MSMPL] INT,
 [UK1PI] INT
    );
END
GO


-- Creating table for dual_dnfunc.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dual_dnfunc')
BEGIN
    CREATE TABLE [dual_dnfunc] (
     [DNFUNC1] NVARCHAR(1),
 [DNFUNC2] NVARCHAR(1),
 [CNT] BIGINT,
 [MIN_SUPTR] INT,
 [MAX_SUPTR] INT,
 [MIN_REPORT] NVARCHAR(5),
 [MAX_REPORT] NVARCHAR(5),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for NUMBEXCEP.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'numbexcep')
BEGIN
    CREATE TABLE [numbexcep] (
     [NUMBEXCEP] NVARCHAR(1),
 [DESCRIP] NVARCHAR(120),
 [HEADTYP] NVARCHAR(1),
 [GREL] NVARCHAR(5),
 [NUMB] NVARCHAR(1),
 [NUMBH] NVARCHAR(1),
 [COMMENT] NVARCHAR(MAX),
 [ROWORD] INT,
 [CNT] BIGINT,
 [PCT] INT
    );
END
GO


-- Creating table for astyp1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'astyp1')
BEGIN
    CREATE TABLE [astyp1] (
     [ASTYP1] NVARCHAR(3),
 [DESCR] NVARCHAR(80),
 [ROWORD] INT
    );
END
GO


-- Creating table for qmark.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'qmark')
BEGIN
    CREATE TABLE [qmark] (
     [QMARK] INT
    );
END
GO


-- Creating table for reportrepset.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reportrepset')
BEGIN
    CREATE TABLE [reportrepset] (
     [REPORT] NVARCHAR(5),
 [REPSET] NVARCHAR(5)
    );
END
GO


-- Creating table for uk.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uk')
BEGIN
    CREATE TABLE [uk] (
     [FILNAM] NVARCHAR(20),
 [UKNUM] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [UKWHERE] NVARCHAR(100),
 [UKCOLS] NVARCHAR(100),
 [CDXTAG] NVARCHAR(10),
 [REDUNDKEY] NVARCHAR(1),
 [UKSQL] NVARCHAR(MAX),
 [ERRCNT] INT,
 [UK1UK] INT,
 [SUBFILNUM] INT,
 [IMPORT] INT,
 [CDXEXPR] NVARCHAR(140),
 [ORDLIST] NVARCHAR(100)
    );
END
GO


-- Creating table for inflmorph1.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'inflmorph1')
BEGIN
    CREATE TABLE [inflmorph1] (
     [MWORD] NVARCHAR(26),
 [PARS7] NVARCHAR(7),
 [LXCLASS] NVARCHAR(1),
 [SYLWORD] NVARCHAR(30),
 [INFLC] NVARCHAR(34),
 [CLS] NVARCHAR(11),
 [PPART] NVARCHAR(1),
 [GRAVE] NVARCHAR(1),
 [CJUG] NVARCHAR(1),
 [DECL] NVARCHAR(1),
 [PREFIX] NVARCHAR(16),
 [TRUNK] NVARCHAR(24),
 [BACK] NVARCHAR(10),
 [BTYPE] NVARCHAR(2),
 [TERMIN] NVARCHAR(12),
 [POSTCOMP] NVARCHAR(8),
 [PTRUNK] NVARCHAR(22),
 [ELDECL] NVARCHAR(2),
 [SUBDECL] NVARCHAR(1),
 [BGEND] NVARCHAR(1),
 [TERMEXCEP] NVARCHAR(1),
 [CLASS] NVARCHAR(1),
 [AUG] NVARCHAR(1),
 [AUG1] NVARCHAR(5),
 [AUG2] NVARCHAR(7),
 [AUGEXCEP] NVARCHAR(1),
 [SECAUG] NVARCHAR(1),
 [BACKEXCEP] NVARCHAR(1),
 [STCNTX] NVARCHAR(1),
 [RECES] NVARCHAR(1),
 [IWORD] NVARCHAR(23),
 [PARSORD] NVARCHAR(8)
    );
END
GO


-- Creating table for TOCSTAT.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocstat')
BEGIN
    CREATE TABLE [tocstat] (
     [CURMODE] INT,
 [ORDER2] INT,
 [ORDER2EB] INT,
 [INDENT] INT,
 [INDENTR] INT,
 [GRAMTAG] INT,
 [CGNTNUM2] INT,
 [COLNAM] NVARCHAR(10),
 [ATCNT] INT,
 [SENPCNT] INT,
 [ORDER2C] INT
    );
END
GO


-- Creating table for tocfcolconst.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tocfcolconst')
BEGIN
    CREATE TABLE [tocfcolconst] (
     [COLNAM] NVARCHAR(30),
 [VAL1] NVARCHAR(5),
 [CONST] INT
    );
END
GO


-- Creating table for subdecl3g.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'subdecl3g')
BEGIN
    CREATE TABLE [subdecl3g] (
     [SUBDECL3G] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [GENDS] NVARCHAR(3),
 [SUBDECLS] NVARCHAR(9),
 [CLASSES] NVARCHAR(8),
 [DECLLIST] NVARCHAR(40),
 [TWOTERMIN] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


-- Creating table for li.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'li')
BEGIN
    CREATE TABLE [li] (
     [LI] NVARCHAR(2),
 [NREPORT] NVARCHAR(5),
 [LEMPROFIL] NVARCHAR(23),
 [DS] NVARCHAR(1),
 [DS2] NVARCHAR(2),
 [CNT] BIGINT
    );
END
GO


-- Creating table for cnstvers.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cnstvers')
BEGIN
    CREATE TABLE [cnstvers] (
     [CNSTROW] INT,
 [BKVERS] NVARCHAR(13),
 [SENP] INT,
 [SETNUM] BIGINT
    );
END
GO


-- Creating table for PCFCOLNAM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pcfcolnam')
BEGIN
    CREATE TABLE [pcfcolnam] (
     [PFILNAM] NVARCHAR(20),
 [CFILNAM] NVARCHAR(20),
 [UKNUM] INT,
 [INST] INT,
 [COMPORD] INT,
 [PCOLNAM] NVARCHAR(10),
 [CCOLNAM] NVARCHAR(10),
 [REDUND] INT,
 [MKCOLCNT] BIGINT,
 [CWHERE] NVARCHAR(100),
 [PWHERE] NVARCHAR(100),
 [ROWORD4] INT
    );
END
GO


-- Creating table for sroot.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sroot')
BEGIN
    CREATE TABLE [sroot] (
     [ROOT] NVARCHAR(22),
 [RSROOTNUM] NVARCHAR(1),
 [SROOTNUM] INT,
 [SROOTCMPL] NVARCHAR(1),
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for dbfcols.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dbfcols')
BEGIN
    CREATE TABLE [dbfcols] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX),
 [COLTYP] NVARCHAR(1),
 [COLWID] INT,
 [FILDATE] DATE,
 [SYSTM] NVARCHAR(20),
 [DELSTAT] NVARCHAR(1),
 [PRK1DBFC] INT
    );
END
GO


-- Creating table for rdiscours.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rdiscours')
BEGIN
    CREATE TABLE [rdiscours] (
     [EXPRESS] INT,
 [LEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(4),
 [REPORT] NVARCHAR(5),
 [LXDTRMTYP] INT,
 [LXDTRMTYP2] INT
    );
END
GO


-- Creating table for viewoutlin.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'viewoutlin')
BEGIN
    CREATE TABLE [viewoutlin] (
     [FCDESCR] NVARCHAR(123),
 [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [FCNUM] INT,
 [HFCNUM] INT,
 [ORDFACTOR] NVARCHAR(9),
 [LEV] INT,
 [RELORD] INT,
 [VIEWID] INT
    );
END
GO


-- Creating table for DFUNC.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'dfunc')
BEGIN
    CREATE TABLE [dfunc] (
     [DFUNC] NVARCHAR(1),
 [DFUNCNAM] NVARCHAR(13),
 [OSC] NVARCHAR(1),
 [FUNCSYSTEM] NVARCHAR(1),
 [ROWORD] INT,
 [COMMENT] NVARCHAR(MAX),
 [CNT] BIGINT,
 [PCT] INT,
 [DSTRUCODE] NVARCHAR(7),
 [DSTRUCNAME] NVARCHAR(22)
    );
END
GO


-- Creating table for okey.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'okey')
BEGIN
    CREATE TABLE [okey] (
     [FILNAM] NVARCHAR(30),
 [UKNUM] INT,
 [APPROVED] INT,
 [ALIAS] NVARCHAR(30),
 [COLNAM] NVARCHAR(30),
 [COMPORD] INT,
 [COLNAM2] NVARCHAR(30),
 [COLNAM3] NVARCHAR(30),
 [COLNAM4] NVARCHAR(30),
 [COLNAM5] NVARCHAR(30)
    );
END
GO


-- Creating table for gamenu0.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'gamenu0')
BEGIN
    CREATE TABLE [gamenu0] (
     [MODRUL] INT,
 [SQLNUM] BIGINT,
 [GNTNUM] INT,
 [SENP] INT,
 [GENDEXCEP1] NVARCHAR(1),
 [GENDEXCEP] NVARCHAR(1),
 [REPORT] NVARCHAR(5),
 [ROWORD] BIGINT,
 [_NullFlags] NVARCHAR(MAX)
    );
END
GO


-- Creating table for source.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'source')
BEGIN
    CREATE TABLE [source] (
     [SOURCE] NVARCHAR(5),
 [SOURCE_DEF] NVARCHAR(120),
 [COMMENT] NVARCHAR(MAX)
    );
END
GO


-- Creating table for mlemmau.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mlemmau')
BEGIN
    CREATE TABLE [mlemmau] (
     [MLEMMA] NVARCHAR(26),
 [LEXART] NVARCHAR(2),
 [LEXARTU] NVARCHAR(5),
 [MLEMMAU] NVARCHAR(42)
    );
END
GO


-- Creating table for uspair.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'uspair')
BEGIN
    CREATE TABLE [uspair] (
     [LXCAT] NVARCHAR(1),
 [DFUNC] NVARCHAR(1),
 [IHFUNC] NVARCHAR(1),
 [CNT] BIGINT,
 [ROWORD] INT,
 [UK1USP] INT,
 [COMMENT] NVARCHAR(MAX),
 [PCT] INT
    );
END
GO


-- Creating table for NONNORM.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'nonnorm')
BEGIN
    CREATE TABLE [nonnorm] (
     [FILNAM] NVARCHAR(20),
 [COLNAM] NVARCHAR(10),
 [COMMENT] NVARCHAR(MAX),
 [NNSQL] NVARCHAR(MAX),
 [FCOLNUM] INT
    );
END
GO


-- Creating table for sctpattern.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sctpattern')
BEGIN
    CREATE TABLE [sctpattern] (
     [SCTPATTERN] NVARCHAR(7),
 [INTERRUPT] NVARCHAR(1),
 [CNT] BIGINT
    );
END
GO


-- Creating table for outdescr.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'outdescr')
BEGIN
    CREATE TABLE [outdescr] (
     [OUTNUM] INT,
 [DESCR] NVARCHAR(80),
 [VAL1] NVARCHAR(1),
 [COLNAM] NVARCHAR(30),
 [CNT] BIGINT
    );
END
GO


-- Creating table for reltyp.DBF

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'reltyp')
BEGIN
    CREATE TABLE [reltyp] (
     [RELTYP] NVARCHAR(2),
 [DESCR] NVARCHAR(80),
 [CNT] BIGINT,
 [PCT] INT,
 [ROWORD] INT
    );
END
GO


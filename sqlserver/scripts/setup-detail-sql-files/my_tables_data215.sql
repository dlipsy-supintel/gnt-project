INSERT INTO [term_comparison] ([TERMS], [COMMENT], [PRK1TRMC]) VALUES (N'lxproto (morphological) vs lexeme (=lemprofil+lexart, semantic)                                     ', N'20Jan10
morphological lexeme mlexeme.dbf (uk=ssmpl-lxprofix-lxsuffix,lexart) is a proper child of semantic lexeme (uk=lemma,lexart) and it is also a proper child of the simplex (uk=ssmpl,lexart), which has a unique lxclass.

SELECT ssmpl,lxprefix,lxsuffix,lexart,upper FROM gnt WHERE class>'' '' GROUP BY ssmpl,lxprefix,lxsuffix,lexart,upper HAVING count(distinct lemma)>1

the inflectional interface will stretch from the inflection (asform.dbf uk=iword,lemma,lexart,declhdwd,ppart) to the morphological lexeme mlexeme, whose key is ssmpl-lxprofix-lxsuffix,lexart.

************Older stuff below
Morphological lexeme (lxprefix+ssmpl) and semantic (stem) lexeme (lemma+lexart) are not identical, neither exactly containing the other. But they are the same at the 99% level and may usually be referred to interchangeably.
The morphological simplex cannot be directly compared to the semantic lexeme because there is no semantic simplex.
17Jan10

Morphological simplex
sele count(distinct ssmpl) from gnt where class>'' ''
4019/4087
Morphological lexeme
sele count(distinct lxprefix+ssmpl) from gnt where class>'' ''
5435/5475
sele lxprefix+ssmpl from gnt where class>'' '' group by lxprefix,ssmpl having count(distinct lemma+lexart)>1
sele lxprefix+ssmpl+lxsuffix from gnt where class>'' '' group by lxprefix,ssmpl,lxsuffix having count(distinct lemma+lexart)>1
39/14 Or less than 1% of morphological lexemes cross into two semantic lexemes.
sele lxprefix+ssmpl+lxsuffix,lexart from gnt where class>'' '' group by lxprefix,ssmpl,lxsuffix,lexart having count(distinct lemma+lexart)>1
7
sele lxprefix+ssmpl+lxsuffix,lexart,upper from gnt where class>'' '' group by lxprefix,ssmpl,lxsuffix,lexart,upper having count(distinct lemma+lexart)>1
3
sele count(distinct lemma+lexart) from gnt where class>'' ''
5466/5465
sele lemma,lexart from gnt where class>'' '' group by lemma,lexart having count(distinct ssmpl)>1
23/22 Or less than 0.5% of semantic lexemes are based on two morphological lexemes.

', 1);

INSERT INTO [term_comparison] ([TERMS], [COMMENT], [PRK1TRMC]) VALUES (N'lexeme vs parshdwd:  parshdwd vs lxprefix-lxproto                                                   ', N'Parshdwd (like lxprefix-ssmpl)is a morphological lexeme within the semantic lexeme lemma.
However, unlike lxprefix-ssmpl, it is properly contained in the lexeme (lemporfil).

SELECT parshdwd,MIN(lemma),MAX(lemma) FROM gnt WHERE class>'' '' GROUP BY parshdwd HAVING count(distinct lemma)>1
SELECT parshdwd,lexart,MIN(lemma),MAX(lemma) FROM gnt WHERE class>'' '' GROUP BY parshdwd,lexart HAVING count(distinct lemma+lexart)>1

--------------------------------------
Parshdwds is probably a temporary concept (18Jan10). It is nearly the same in concept to lxprefix-ssmpl, but not as carfully anchored to the variance of word morphology. Basically they are two rival concepts duking it out for the same slot, developed independently from different perspectives to different standards of morphological exactness. Generally the older ssmpl is far superior because it has the simplex generalization. But it is also bogged down in the postcomp breakown into compound parts, and as such introduces far more balky, unstreamlined baggage into a syntactical system than I want.


18 parshdwd (in about 11 pairs of ssmpl) have further morphological breakdown.
SELECT parshdwd,MIN(ssmpl),MAX(ssmpl) FROM gnt WHERE class>'' '' GROUP BY parshdwd HAVING count(distinct ssmpl)>1

Conversely 41 lxprefix-ssmpl are further broken down by parshdwd (sometimes for different declensions but more often for the compord breakdown of ssmpl)
SELECT lxprefix,ssmpl,MIN(parshdwd),MAX(parshdwd) FROM gnt WHERE class>'' '' GROUP BY lxprefix,ssmpl HAVING count(distinct parshdwd)>1

', 2);

INSERT INTO [term_comparison] ([TERMS], [COMMENT], [PRK1TRMC]) VALUES (N'dproto vs declhdwd                                                                                  ', NULL, 3);

INSERT INTO [term_comparison] ([TERMS], [COMMENT], [PRK1TRMC]) VALUES (N'indicative augment [secaug vs augexcep]                                                             ', N'The only inflections that are augmented are indicative imperfect and aorist (and rarely pluperfect) (perfect reduplication is not an augment, although it also goes after the prepositional prefix).

inst.aug (indicative tens=I/A/L) is a useful identifier because it differentiates from the general ppart level (Statistically it is one of the five main levels of the word: simplex, lexeme, ppart, augment, inflection, where the participle level parallels the indicative augment level). The 5 levels are determined by observing the jumps in numbers.

aug1	the initial (usually vowel) part of the ptrunk that is to be substituted (by crasis with the augment) to form trunk
aug2	the result of the augmentation/crasis to be substituted for aug1 in forming trunk
		ptrunk - aug1 + aug2 => trunk  (trunk reflects the augment but ptrunk does not)
', 4);

INSERT INTO [term_comparison] ([TERMS], [COMMENT], [PRK1TRMC]) VALUES (N'the relation between ptrunk and trunk                                                               ', N'In general

SELECT * from gnt WHERE lxclass=''V'' AND NOT mood+tens$''II,IA,IL'' AND ptrunk=trunk
20989

SELECT ssmpl,ppart,ptrunk,count(*) from gnt WHERE lxclass=''V'' AND ptrunk>'' '' AND  NOT ssmpl+ppart+ptrunk in (sele ssmpl+ppart+trunk FROM gnt WHERE lxclass=''V'' AND (mood<>''I'' OR NOT tens$''IAL'')) GROUP BY ssmpl,ppart,ptrunk
', 5);

INSERT INTO [term_comparison] ([TERMS], [COMMENT], [PRK1TRMC]) VALUES (N'comparison between component, member, partner                                                       ', N'Partner-in a relation

Grammatical Commentary of the GNT  (GC) is  a relational data base with a set  of 380 TABLES (filnam.dbf) containing uniquely named COLUMNS (colnam.dbf) and  at least one column called the unique key UK of each table containing a UNIQUE VALUE per row of that table (see uk.dbf and ukcolnam.dbf). GC has 1280 columns, all with system-wide valid values except 34 reusable columns (see vvtype.dbf) with no system-wide valid values. These reusable columns occur in more than one table but lack relational value between tables. Some reusable fields may be UKs of tables. For example about 200 tables have UKs called roword or descr, but the columns have no valid values across the GC system. GC has over 3000 table-column combinations (fcolnam.dbf). 750 of these combinations are reusable (vvtype=R). Some tables also have multi-column UKs (uk and ukcolnam). The columns, particularly the non-UK  columns in a  table, are the ATTRIBUTES/PROPERTIES of the table/ENTITY. ROWS are the members of the  tables.

I. Kinds of valid value fields/columns:
A. parent
1	210 	primary parent UK	 defines the column which also occcurs in child tables as a  foreign key FK
2	43		secondary parent UK also with children
3	64		self interpreting non unique key. a secondary kind of parent. all valid values occur in one identified parent but the column occurs in child colums
B. 1-table
4	203	UK that has no child FK
5	336	self interpreting non unique column only occurring in 1 table
C. codes
6	362	codes,  essentially a primary parent like 1 above but the 362 master tables all reside in code.dbf distinguished by colam and having a decode lable colum
7	111	logical operators with T/F values
II. reusable columns vvtype=R
In addition to the valid value columns there are 34 reusable columns that have no system-wide valid value source definition.


There are 380 tables and 1280 named columns in GC. AIf a table''s UK contains ALL the values of GC but the column also occurs in other tables, .then the inclusive table is  the MASTER  or PARENT table and  the  other tables  are  CHILD tables and  the column in the child tables is called a foreign key FK. The child table  has its own FK. If the child FK is the same as  the  Parent, the child is a subset extension to hold extra attributes for some identified subset. Ordinarily the child table (file) will have more rows and will have a different UK.


If the UK of one table, called the MAS name also occurs in another table, called  the CHILD TABLE,  the same value occurs in more  than  one  row  sometimes but all , then  it is a foreign key

Any SET of PARTNERS where one kind  of partner is differentiated from the other in all the PAIRS is a RELATION between 2 partners of a  set. Each partner (ROW and Column) is a uniquely identified MEMBER of the of the whole (TABLE). In the Greek New Testament 

The partners could be called members but are better called partners of  the named relation.
The primary relation in a hierarchicl word-word syntax like GC is the head-dependent pair, called a  connection, between two word rows in the GNT, each with a UK ID, gnt.gntnum.  Gntnum  is a unique key (UK) of the GNT, which has separate rows for punctuation, although if more than one punctuation mark occurs sequentially, they are clustered into one puncstring in 1 row of GNT, but K''AN is separate into 2 sequential rows of GNT because the 2 words have different syntax and morphological attributes. The hea-dependent relation is facilitated by the head pointer gnt.hdptr from the dependent row to the head row. That is  because head-dependent relations are hierarchical: each dependent has 1 or 0 heads (many-to-1) but each head may have 0-many dependents (1-to-many). In contrast, codes, like gnt.class=C, have a 1-1 relation between the code and the decode label class.descr (both in 1 row of the class.dbf table). Class is the UK of class.dbf. So  there is  a many-to-1 class relation from the GNT word rows to  the  class label and other class  properties. GNT.class is called a  foreign key (FK)
2-member relations, like a a syntactical head-dependent pair, a connection, based on gnt.hptr have 2 partners(usually a head  and dependent partner). Any 2 attributes in the same row of a table have an implicit pair relation and are partners.
The head-dependent pair/relation is implicit in the GC system between 2 rows of the same hierarchical table like GNT. This is called a selfjoin key/pointer.
There is no explicit table that identifies the pair like (320 TOU, 322 IJSOU ) where 320 is the ID (gntnum) of the dependent and 332 is the ID of the head,
	althouh such a relational table could easily be extracted from GC using SQL,  UKs and FKs.
Another 2 implicit self-join partner relations are before and after  adjacency, where the partners are before  and after defined by a.gntnum+1=g.gntnum. These 2 relations and partners are reciprocal. In this case,  sometimes the before or after partner may be a puctuation. A variant of this before-after reation would be to disregard intervening  punctuation rows (a.gntnum2+1=g.gntnum2) so that  both partners  are  always a word, and both  play both roles except maybe the first or last word of the Bible/book/chapter/sentence/book.
The before-after relations are sequential  order and need no explicit self-join pointer like hdptr.
Some binary ordered partnerships are 1-to-1, which is mant-to-1 going  both ways. Each string of GNT words from the last period or 1st word   to the next string

Many-to-1 selfjoin pointers allow the 


Often the grammarian wishes to compare some attribute of the 2 members, and this forms an extended relation.
Often such a 
However, these  pairs naturally extend to functional  pairs, like articular substantival or articular adverbial connections.
The relation is normally posted on the dependent  (since the connection dependent only has 1  head)
	where a head value may be repeated under a new name like HCLASS, HLXCLASS,  HCAT,
(ACFPAIR, , FPAIR, HIERPAIR, LXACFPAIR, USCPAIR)

Hierarchicl chain
The connection  partners can be chained into a hierarchical chain or  line like  the syntax chain  of command.
(HIER)

Link  in  the hierarchical chain
is the 2 partner relation in  

ANCPAIR TOCPAIR

Ananother common 1-many hierarchical relation occurs in the system tables or columns



These partners could be called members,although it is better and clearer to call them  partners.
The majority of relations  are  partnerships with 2 partners (such as parent-child tables) are partners (partership)

Members
Constructions (like coordinate construction, kaigrp and negative construction cnstn ) have members
Multimember relations like  OC also have members.

', 6);

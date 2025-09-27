INSERT INTO [viewunion] ([VIEWUNION], [COMMENT], [COMMENT2]) VALUES (N'structure ', N'SELECT a.gntnum2,c.gntnum2 as subgntnum2,a.bkchapvers,a.gntnum,a.is,a.sect,a.rank,a.hdptr,;
	b.intimlev,c.gntnum as subgntnum,c.rank as subrank,c.sect as subsec,;
 	h.relrank,h.strucrn,h.sanatomy;
	FROM gnt a,gnt b,gnt c,hierpair g,hierpair h; 
	WHERE a.gntnum=h.gntnum AND c.gntnum=h.subgntnum and h.relrank>0;
	AND a.gntnum=b.hdptr AND b.gntnum=g.gntnum AND c.gntnum=g.subgntnum;
union SELECT a.gntnum2,c.gntnum2 as subgntnum2,a.bkchapvers,a.gntnum,a.is,a.sect,a.rank,a.hdptr,''H'' as manatomy,c.gntnum as subgntnum,c.rank as subrank,c.sect as subsec,;
 	h.relrank,h.strucrn,h.sanatomy;
	FROM gnt a,gnt c,hierpair h; 
	WHERE a.gntnum=h.gntnum AND c.gntnum=h.subgntnum and h.relrank=0;
	into cursor hierpairview 

', N'5Sep12 this sql has become obsolete (or needing major simplification)
	now that anatomy->intimlev has been revised and withdrawn from hierpair members
	and normalized to gnt dependent component.
	
The purpose of this union is to show that the anatomy and relintim, inheritied from substructure headword, are inherited properties of structure word occurrance from the intermediate parent table,
but the anatomy and relintim (H,0) of the structure headword are properties of the headword in the structure.
16Dec09

So this union view cannot be constructed as an ordinary view (without the union), even though it seems intuitive that such a construction should be possible. It seems that the relate sould be able to be performed and the two values could be changed with the iif() function. However this is not the case. The headword cannot be related to any dependent for two reasons. First a dependent does not always exist. Second in the self join the "dependent" would be not be identifiable.

SHOULD HIERPAIR CARY SANATOMY/RELINTIM OR NOT?
An alternate way of explaining this view is to say that it is a test whether hierpair.sanatomy/relintim are redundant and should be eliminated.  The frame table for the view/edit form is hierpair where subgntnum is the row to be displayed. The conclusion is that since the relates are not possible to perform in a uniform way, the 2 columns should probably continue to be carried on hierpair until we learn how to relate them successfully in a form.

Here is the evidence that the 2 columns can be derived in the union (and the explanation why the view contains them both twice): BROWSE LAST FOR sanatomy<>manatomy OR relintim<>relintim1

A second relevant observation about the view union is that it is not simple or efficient. The sql is slow to execute so the columns are not readily available.


SELECT a.gntnum2,c.gntnum2 as subgntnum2,a.verse,a.gntnum,a.isn,a.sect,a.rank,a.lev,a.hdptr,;
	b.manatomy,b.relintim as relintim1,;
	c.gntnum as subgntnum,c.rank as subrank,c.lev as sublev,c.sect as subsec,;
 	h.chain,h.strucrn,h.sanatomy,h.relintim;
	FROM gnt a,gnt b,gnt c,hierpair g,hierpair h; 
	WHERE a.gntnum=h.gntnum AND c.gntnum=h.subgntnum and h.chain>0;
	AND a.gntnum=b.hdptr AND b.gntnum=g.gntnum AND c.gntnum=g.subgntnum;
union SELECT a.gntnum2,c.gntnum2 as subgntnum2,a.verse,a.gntnum,a.isn,a.sect,a.rank,a.lev,a.hdptr,''H'' as manatomy,00 as relintim1,;
	c.gntnum as subgntnum,c.rank as subrank,c.lev as sublev,c.sect as subsec,;
 	h.chain,h.strucrn,h.sanatomy,h.relintim;
	FROM gnt a,gnt c,hierpair h; 
	WHERE a.gntnum=h.gntnum AND c.gntnum=h.subgntnum and h.chain=0;
	into cursor hierpairview 

');

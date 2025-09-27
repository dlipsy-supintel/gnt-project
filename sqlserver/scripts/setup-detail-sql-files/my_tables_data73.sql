INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'astconstruction list                                                                                                    ', N'sentence                                          ', N'List (table) of construction names in the sentence, identified by the lead part word
The construction list should be tilable with other sentence epages and coordinated with the other sentence pages (section, tree), single construction.
It should have a scroll-bar/line-hyperlink so that moving the cursor down the list changes the display in the single-construction epage.
(I don''t think this is possible in HTML because the pages are deliberately non-coordinated).
The construction list is not ordered sequentially. Instead, it is outlined by the construction outline (as in the TOC).
This may be impossible since the outline names are too long.

', 1);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'single construction within the sentence                                                                                 ', N'construction in the sentence                      ', N'The single page would show
1. parts list of the bare construction (names of the parts and their words and their lemmas (from cnstpart5) and their properties from cnstpmast)
2. the full construction including all structure members of all parts.
3. window of the verbal description of the construction and how it works.
4. navigation links to all instances (construction groups) of this construction', 2);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'sectioning                                                                                                              ', N'sentence                                          ', NULL, 3);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'tree                                                                                                                    ', N'sentence                                          ', NULL, 4);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'grammatical relation                                                                                                    ', N'dependent word in the sentence                    ', N'Of course the binary grammatical relations are the main subset of constructions, and could be subsumed under the construciton list.
But it seems useful to supply a list of pure reports since each word in the sentence has exactly one (in the proximal hierarchy), and these reports are conspicuiously listed in the tree, whereas the constructions in general are more sporadic.', 5);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'lemma list                                                                                                              ', N'sentence                                          ', NULL, 6);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'lemma                                                                                                                   ', N'word occurrence in sentence                       ', NULL, 7);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'grammatical rules and constraints list                                                                                  ', N'sentence                                          ', N'It will be very hard to unearth all the rules and constraints that apply to each sentence, but a start can be made with which sentences each constraint targets.
', 8);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'constraint exception lists                                                                                              ', N'sentence                                          ', NULL, 9);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'referencing lists (antecedents)                                                                                         ', N'book/NT                                           ', NULL, 10);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'discourse                                                                                                               ', N'book/NT                                           ', NULL, 11);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'discourse                                                                                                               ', N'sentence                                          ', NULL, 12);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'morphology, class, parsing, declension, conjugation                                                                     ', N'word occurrence in sentence                       ', NULL, 13);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'verse notes                                                                                                             ', N'sentence                                          ', NULL, 14);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'structure arcitecture (gaps/postpositive interrupter)                                                                   ', N'word                                              ', NULL, 15);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'structure tree                                                                                                          ', N'word                                              ', NULL, 16);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'epage menu                                                                                                              ', N'sentence                                          ', N'This is a list of epages available for the user to bring up while viewing the sentence.', 17);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'relations                                                                                                               ', N'word                                              ', N'This is a list of all the set and binary and construction relations of all kinds that this particular word participates in.
The relations may be distal, reference, alternate, elliptical source', 18);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'ellipsis (relations node)                                                                                               ', N'elliptical word/relational node)                  ', NULL, 19);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'transformations                                                                                                         ', N'sentence                                          ', NULL, 20);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'sectioning                                                                                                              ', N'NT                                                ', NULL, 21);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'hierarchical word-node tree                                                                                             ', N'NT                                                ', NULL, 22);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'coding policies list                                                                                                    ', N'                                                  ', NULL, 23);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'normalization columns, tables, keys, foreign keys                                                                       ', N'                                                  ', NULL, 24);

INSERT INTO [epage] ([DESCRIP1], [PER], [COMMENT], [PRK1EPAGE]) VALUES (N'compound node tree                                                                                                      ', N'                                                  ', N'This tree (diagram) has an extra node for each coordinate construction (that is either separate from the conjuncts or is above one of them, probably the lead conjunct). This tree has two kinds of slant edges, the regular subordination and the compound edge. They may be distinguished by color or line-type.
(See syntprojlog.rtf 16Nov2011 and paper diagrams whose indes is stored in papers.dbf)
', 25);

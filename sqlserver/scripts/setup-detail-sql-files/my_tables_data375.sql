INSERT INTO [cnsttriggr] ([CNSTTRIGGR], [DESCR], [COMMENT]) VALUES (201, N'virtual matrix for postpositiv 1st in matrix: clause subj doubles for CIR subj  ', N'The nominative subject is also the implicit subject of a circumstantial participle (as it usually is),
	but in this particular occurrence there is a postpositive that indicates that the subject should also be the subject of the participle.
Since there is no subject report for a nominative participle, this trigger 201 indicates that there is a virtual subject of the circumstantial participle.
And furthermore, there is a virtual participial phrase containing this virtual subject and the actual postpositive, which is in virtual second place in that virtual structure.)
gnt.cnsttriggr=201 is used by syntsxql.sqlnum=984 to bypass the normal requirement for this cnstgrp.
gnt.cnsttriggr=201 will also be programmed for cnstpmast5.prg to generate a 201 cnstgrp in cnstpart5.dbf with this cnstnum.
(this will be programmed later)


Theoretically, an alternate trigger to cnstnum=201 would be a report=SUBJUX where the subject has a dual citizenship in the main clause and in the virtual circumstantial partipial phrase), after the dual pattern of DOSUN. However, since the report is mainly focused on the proximal grammatical relation, it is preferable to leave that as the simple SUBJ and let the gnt.cnsttriggr trigger the virtual structure in cnstpart5 (which is a construction, not a structure, there).

Initiated 1Jul2011 for SU in LK22:32
Postpositive rule 1 is that the postpositive does not come first in its matrix (see sqlnum=984).
However there exceptions where it does come first.
But conceptually in the complex world of constructions, there is another, virtual matrix in which it does come second.
');

INSERT INTO [cnsttriggr] ([CNSTTRIGGR], [DESCR], [COMMENT]) VALUES (202, N'virtual matrix for postpositiv 1st in matrix: clause DO =OCIR subj              ', N'The accusative DO of the clause is also the implicit subject of an OCIR circumstantial participle
	but in this particular occurrence there is a postpositive that indicates that the DO should also be the accusative subject of the participle.
Since there is no subject report for a accusative participle, this trigger 202 indicates that there is a virtual subject of the accusative circumstantial participle.
And furthermore, there is a virtual participial phrase containing this virtual subject and the actual postpositive, which is in virtual second place in that virtual structure.)
gnt.cnsttriggr=202 is used by syntsxql.sqlnum=984 to bypass the normal requirement for this cnstgrp.
gnt.cnsttriggr=202 will also be programmed for cnstpmast5.prg to generate a 202 cnstgrp in cnstpart5.dbf with this cnstnum.
(this will be programmed later)
cnstnum=201,202 are similar but not the same.

Theoretically, an alternate trigger to cnstnum=202 would be a report=DOSUC where the DO has a dual citizenship in the main clause and in the virtual circumstantial partipial phrase), after the dual pattern of DOSUN. However, since the report is mainly focused on the proximal grammatical relation, it is preferable to leave that as the simple DO to preserve transitivity of the predtyp and let the gnt.cnsttriggr trigger the virtual structure in cnstpart5 (which is a construction, not a structure, there).

Initiated 1Jul2011 for CL 1:21 UMAS POTE ONTAS
Postpositive rule 1 is that the postpositive does not come first in its matrix (see sqlnum=984).
However there exceptions where it does come first.
But conceptually in the complex world of constructions, there is another, virtual matrix in which it does come second.
');

INSERT INTO [cnsttriggr] ([CNSTTRIGGR], [DESCR], [COMMENT]) VALUES (205, N'the initial parenthetic I tell you that.                                        ', N'2Jul2011
For a long time I was using the initial parenthetic report=DPRN1 meaning (I tell you).
It was supposed to be insightful that this was not really a discourse control verb but mearly an emphatic adverbial (dependent) parenthesis.
However ');

INSERT INTO [cnsttriggr] ([CNSTTRIGGR], [DESCR], [COMMENT]) VALUES (206, N'boundary swing component                                                        ', N'A swing component is usually a dependent component of a VP (like a PP, DO, IO) placed on the border of  two VP''s with no intervening verb (not necessarily of the same morphological class or level)  so that it might belong to either with good sense, which ambiguity is either a crux to decide the correct head, or an intentional word economy indicating that the component belonging to both VP.

(A boundary swing component is distinguished from a participial subject, which also might be subject of either the clause or the circumstantial participle (propably the circumstantial participle in the Greek mind but not conventionally so construed in conventional syntax) because it comes before the participle. The same ambiguity of head occurs there, but the boundary ambiguity does not exist. If the criterion of structure continuity were applied, the subject would unhesitatingly be assigned to the participle. But the participial "subject" construction conflicts with the principle that the participle, other than genitive absolute, does not have its own subject.)

Generally, the component would have the same function in either VP, but neuter substantives or substantivized heads have ambiguous nominative/accusative case.
In translation, a boundary swing component is commonly indicating by supplying a pronoun for the second use.





Romans 3:19 and we know that whatever the law says TO THOSE EN THE LAW, it says TO THEM so that every mouth may be stopped and everyone may be subject to the judgment of God.
');

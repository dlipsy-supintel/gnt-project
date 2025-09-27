INSERT INTO [claustyp] ([CLAUSTYP], [DESCR], [CLASS], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'MCLAU', N'main clause  (independent or dependent but not subordinate)                     ', N'f', NULL, 4108, 66, 1);

INSERT INTO [claustyp] ([CLAUSTYP], [DESCR], [CLASS], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'SCLAU', N'subordinator clause (subordinate with non-interrogative subordinator)           ', N'f', N'Unit=SCLAU stands for subordinator clause.
A subordinator is a subordinating conjunction like OTI or INA.

The clause marked with unit=SCLAU has a direct dependent with report=''SCONJ''.
Normally subordinators and main conjunctions (report=MCONJ) have a distinct set of lemmas.


SCLAU does NOT stand for subordinate (dependent) clause.
MCLAU,RCLAU,QCLAU,SCLAU are all subordinate(dependent) clauses.

SELECT lemma,count(*) FROM gnt WHERE report=''SCONJ'' GROUP BY lemma

Clauses are divided along two main axes: independent-subordinate and main-subordinator-relative-interrogative-relative.
In the sloppy standard English grammars, main and independent are synonyms and subordinator and interrogative relative clauses are unknown (although they exist).
In reality, the  majority of subordinate clause are not subordinator clauses. Many main discourse clauses are subordinate, not independent.  Subordinator clauses can be independent (fragments). English grammar writers overlook these contradictions when they define their terms. In contrast to the almost universal sloppiness of English grammar (although very detailed), GNTGC applies explicit objective tests for its classifications that can be reproduced and double checked by others.

While the term subordinator clause is unknown in English grammar and will seem unnecessary to English speakers and while the distinction between subordinate clause and subordinate clause will seem pedantic and unnecessary to beginning students and grammarians alike, this is unfortunately only a sign of the typical breeziness and sloppiness of English thinking, not a sign of good judgment. Germans, who are more systematic, would accept the distinction without objection.
However, the shocking fact is that the majority of subordinate clauses in the NT are main clauses or relative or interrogative relative clauses, not subordinator clauses. If a programmatically verified grammar system like GNTGC were forced to restrict itself to the sloppy ambiguous English concept of main clause and subordinate clause, then many useful results would be impossible. Consider the fact that the imperative mood can only be used in main clauses, not the other three clauses. It is used in both independent and subordinate clauses. Simple grammatical facts like this will not be found in English grammars of the Greek NT or elsewhere because their terminology, confusing main and independent, subordinate and subordinator, is too sloppy to discover or express them. English speaking students are eager to get through the material quickly and grammarians are eager to pander to them, but the intelligent, systematic students who want to know are discriminated against and shortchanged.  Experimental science was discovered by Christians who knew that the laws and rules come from God and can be discovered by testing. God tests his people by their obedience to his law. Experimental science as developed by Christians is objective. Technology has always been advanced by experimentation. The name of science has been stolen by athiests, who then insert their own non-experimental opinions and religions like evolution, the big bang, or the normative so-called social sciences into science.



', 1353, 22, 2);

INSERT INTO [claustyp] ([CLAUSTYP], [DESCR], [CLASS], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'RCLAU', N'relative clause (subordinate with relative/corellative pronoun)                 ', N'f', N'Normally the relative clause is attributive or substantival

SELECT dfunc,COUNT(*) FROM gnt WHERE claustyp=''R'' GROUP BY dfunc
B 17
J 411
S 211

Here is a list of adverbial (or substantival modifier) relative clauses
SELECT b.dfunc,b.acfpair,b.grel,b.report,COUNT(*),2 as ord FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.senrn>b.senrn AND b.claustyp=''R'' AND (b.dfunc=''B'' OR b.acfpair=''Z'') GROUP BY b.dfunc,b.acfpair,b.grel,b.report;
	UNION SELECT b.dfunc,b.acfpair,b.grel,b.report,COUNT(*),1 as ord FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.claustyp=''R'' AND (b.dfunc=''B'' OR b.acfpair=''Z'') GROUP BY b.dfunc,b.acfpair,b.grel,b.report;
	INTO CURSOR adverbial_subs_mod_rclau_distrib

SELECT b.dfunc,b.acfpair,b.grel,b.report,COUNT(*),2 as ord,b.semfunc,a.class,a.dfunc FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.senrn>b.senrn AND b.claustyp=''R'' AND (b.dfunc=''B'' OR b.acfpair=''Z'') GROUP BY b.dfunc,b.acfpair,b.grel,b.report,b.semfunc,a.class,a.dfunc;
	UNION SELECT b.dfunc,b.acfpair,b.grel,b.report,COUNT(*),1 as ord,b.semfunc,a.class,a.dfunc FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.claustyp=''R'' AND (b.dfunc=''B'' OR b.acfpair=''Z'') GROUP BY b.dfunc,b.acfpair,b.grel,b.report,b.semfunc,a.class,a.dfunc;
	INTO CURSOR adverbial_subs_mod_rclau_distrib

a surprising complexity of low-frequency 11 reports
RPEND,RPNDB,GEN,GEN2,TCLFT are quite straintforward,
	and even CACCF is like a normal accusative pendent without the resumption pronoun.
BFJ and BFO are also sort of distinctive by the head.

EPXRF is supposed to be a whole clause epexegetical RCLAU.
EPEXR looks like it should be attributive at first.
However it is not gender concordant because its RP subject is neuter but its head is not.

', 648, 11, 3);

INSERT INTO [claustyp] ([CLAUSTYP], [DESCR], [CLASS], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'QCLAU', N'relative interrogative clause(subordinate with interrog pronoun or subordinator)', N'f', N'relative interrogative clause (gnt.claustyp=QCLAU)
The interrogative clause with mclauftyp=m is the matrix clause of an interrogative word like PWS or MJ.

This is a technical term, referring to syntactical form, not to semantic force.
The QCLAU is equivalent to a relative clause semantically, even though it is constructed as an interrogative clause. If it were lifted out of its dependent position in the sentence to the discourse verb, it would actually constitute a independent interrogative clause and have no relative aspect.
There are two kinds of QCLAU
1. with the interrogative pronoun TIS,POIOS,POSOS,POTAPOS (like the relative pronoun OS,OSOS,OSTIS,OPOIOS,OIOS)
2. with the interrogative subordinator POQEN,POTE,POU,POS,EI
	where EI is a discourse subordinator in this occurrance', 93, 2, 4);

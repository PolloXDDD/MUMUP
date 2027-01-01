# MUMUP ALPHA O — native C++ source refinement

## Status and scope

This is a source-level mathematical proof of partial functional correctness, supported by 38 machine-checked SMT verification conditions over unbounded integers, arrays and algebraic datatypes. It is **not** an end-to-end mechanically checked C++17 semantics proof. The C++ statements are manually related to the SMT models, and the global inductions below are mathematical arguments, not proofs checked by a proof assistant. The original Lean source is included for inspection; it was not recompiled in this environment. The claims concern the attached, unmodified solver, SHA-256 as recorded in `verification.txt`.

The trusted assumptions are the specified sequential C++17 semantics of `std::map`, `std::vector`, allocation and ordinary integer operations; a conforming compiler and execution environment; a valid parsed input on a 64-bit `size_t` target; and the supplied Lean theorems `MUMUP_correct` and `unifiedDecisionCorrect`. A successful return excludes resource exhaustion, exceptions, external termination, and hardware faults. No linear bound is claimed. In particular, `unifiedDecision` may run out of resources even when the original formula alone could be decided.

## Theorem (source-level partial refinement)

For every finite well-formed CNF F with a representable number v of variables and valid signed DIMACS literals, if `solve(Input{v,F}, budget)` in `MUMUP_solver.cpp` returns normally with Boolean b, then

    b = MUMUP.unifiedDecision (encode F)
    b = true  iff  MUMUP.SAT (encode F).

Here `encode` preserves clause order and literal order, converting a signed literal l to `(Fin(v, abs(l)-1), l>0)`. If the top-level program reports `s SATISFIABLE` or `s UNSATISFIABLE` after successful parsing, that answer therefore has the corresponding logical meaning under these assumptions. `UNKNOWN` and error exits are not SAT/UNSAT answers. This does not assert identical resource consumption or equal termination behavior.

## 1. Concrete arena invariant (C++ lines 67–94, 135–139)

Let L be `nodes.size()`, N the sequence `nodes`, and M the finite map `index`. The invariant I is:

1. For every 0 <= j < L, N[j] is a valid key at index j: constants are canonical, atom indices are between 1 and v, polarities are Boolean, and binary child IDs are strictly smaller than j.
2. For every 0 <= j < L, M[N[j]] = j.
3. For every key k in dom(M), M[k] is in [0,L) and N[M[k]] = k.
4. No two distinct indices have the same key (follows from 2).

The `std::tie` comparator is the lexicographic order of the three unsigned fields. Obligations 31–33 prove irreflexivity, transitivity and agreement of comparator equivalence with key equality. Under the standard `std::map` contract, lookup and insertion consequently have the mathematical finite-map semantics used in the model. The SMT model represents absent map keys by negative values and valid entries by nonnegative indices.

Initialization: both native containers start empty, so I is vacuous. Obligation 01 checks the empty domain for the forward direction; the reverse direction is vacuous because the map is empty by construction.

Preservation: `intern(k)` checks the new key against the current size. In the hit branch, no mutation occurs and the returned ID denotes k (02). In the miss branch, no old ID is associated with k. A successful append at index L and successful map insertion at key k implement precisely `N' = store(N,L,k)` and `M' = store(M,k,L)`. Obligations 03–11 establish preservation of all old mappings, addition of the new mapping in both directions, unchanged missing keys, old and new validity and uniqueness. Obligations 12–14 establish validity of binary, constant and atomic keys from the corresponding caller conditions. Thus I is preserved by induction over the number of completed insertions. An exception does not produce a successful `intern` return; the theorem does not depend on recovering a usable arena after an exceptional path.

## 2. Decode and canonical identity (lines 67–107)

For j in [0,L), recursively define D(j) as the ordered Lean expression described by N[j]. The constructors are `constant`, `atom`, `conj`, `disj`. Strictly decreasing child IDs make D well-founded. The map/append invariant ensures previously decoded nodes never change.

Claim: D(i)=D(j) iff i=j. For the forward implication use strong induction on max(i,j). Distinct tags decode to distinct constructors (17). At leaves, equality of decoded fields implies equality of native keys (16). At binary nodes, equality of decoded expressions implies equality of their respective child expressions. Each child pair has strictly smaller maximum ID, so the induction hypothesis identifies the child IDs. Obligation 15 checks the resulting key equality. Key uniqueness (10) then gives i=j. The converse is reflexivity. This argument does not assume a bounded number of nodes.

The predicate `exprEqual` in Lean agrees with structural equality by structural induction, since it compares constructor tags, literal fields, and ordered pairs of children recursively. Consequently the native `p==q` in `compressed` agrees with Lean `exprEqual` on decoded expressions. Obligations 18–21 show exact ordered-expression agreement for `smart` and `compressed`, including complementary atoms. They are stronger than equality of truth values for these local operations. Each native return denotes the corresponding Lean expression; its ID is valid by the invariant and the semantics of `intern`.

## 3. Explicit stack refinement (lines 108–120)

Fix the pivot and substitution flag. Let R be the Lean `compressExpr` transformation if substitution is false, or `compressedSubstitute` for the chosen pivot and value otherwise. For a leaf the returned ID decodes to R(D(root)), by obligation 22. For an internal frame `(id,left,phase)` the control states mean:

- phase 0: neither subtree has been processed;
- phase 1: the left subtree has been scheduled; when this frame resumes, `result` denotes R(left child);
- phase 2: `left` stores the completed left result; when this frame resumes, `result` denotes R(right child).

Proof by induction on the height of D(id): a leaf completes immediately and pops its frame. At an internal node phase 0 sets the resume state and pushes the left child. The induction hypothesis applies to that child. When it returns, phase 1 stores the correct result and pushes the right child, to which the induction hypothesis also applies. Phase 2 calls the previously proved compressed operation. Obligation 34 checks the recursive combination equation given both child results. The popped frame returns exactly R(D(id)). `result` is read only after the corresponding child has returned. The initially zero `left` is not read until assigned. The reference `f` is not used after `stack.push_back` or `stack.pop_back` in an iteration; the next iteration obtains a fresh reference. `k` is a copied value, not a reference into a possibly reallocated arena.

In the ideal unbounded resource model, define W(leaf)=1 and W(binary)=3+W(left)+W(right). Give a phase-0 frame weight W(id), a phase-1 frame weight 2+W(right), and a phase-2 frame weight 1; sum over the entire stack. The sum is nonnegative and decreases by exactly one on every iteration (23–26), including the iterations that push child frames. Hence the stack procedure terminates abstractly. In actual C++ an allocation or configured budget can interrupt it; this is not an asymptotic runtime bound.

## 4. Construction and existential elimination (lines 140–148)

`build` initializes the clause accumulator to false and scans each clause right to left using `smart(3,atom(l),r)`. By induction on the suffix processed, its decoded accumulator equals `clauseExpr` of that suffix. The formula accumulator starts at true and scans clauses right to left with `smart(2,r,root)`; the same suffix induction yields `cnfExpr`. These two fold inductions include the empty formula and empty clauses.

By section 3 `compress(build(F))` decodes to `compressExpr(cnfExpr(encode F))`. For each native variable i=1,...,v, `project` rewrites the same immutable decoded input first with false and then with true, and combines the results with compressed OR. Sections 2 and 3 show that the result decodes to `compressedProjection` at Lean variable i-1. Obligation 30 validates this index conversion. An induction on the loop iteration count therefore shows that the final decoded root is exactly `compressedElimination(encode F)`. The zero-variable case is the initial accumulator without iterations. On the chosen 64-bit platform, obligations 28–29 establish the relevant literal and loop integer bounds for the parser-admitted range. The finite vector/container limits and valid indices are covered by the standard-library contract on normal completion.

## 5. Evaluation (lines 121–132)

Fix the all-false assignment used by `decide`. Induction on j proves the prefix invariant `values[k] = evalExpr falseAssignment (D(k))` for all k<j. Constants and literals agree directly: an atom with positive sign evaluates to false, a negative atom to true. For a binary node, both children are in the already evaluated prefix (27), and applying the matching Boolean connective agrees with the Lean expression (37). Storing the value preserves the previous prefix and extends it by the current node (35–36). Thus evaluating the root returns exactly `compressedDecision(encode F)` by section 4. Evaluating additional earlier nodes changes neither the root denotation nor the result. It can affect runtime and resource exhaustion.

## 6. Unified decision and parser (lines 34–66, 150–168, 182–184)

The preliminary reduction keeps literals representable and within the declared variable range: it removes clauses, substitutes a signed existing variable for another, or concatenates clauses after removing a pivot. It never modifies `in.f` because it returns independent vectors and accepts `const CNF&`. Negating a valid literal is representable (28). The preliminary reduction need not preserve satisfiability in both directions for this particular final decision theorem.

In the original Lean `unifiedDecision` and in native `solve`, both Boolean branches evaluate the original formula. Thus if the preliminary call returns normally, the result of the full function is the original decision, regardless of that preliminary Boolean (38). Section 5 shows the original native decision is the original Lean decision. The supplied Lean source proves `MUMUP_correct` and `unifiedDecisionCorrect`; these complete the stated logical result. This argument establishes equality of final successful answers, **not** equality of every intermediate reduction or execution trace.

For the parser, a successful return requires a header, terminated clauses, matching clause count, and all nonzero literals in range. On the target 64-bit platform the header and nonzero literal checks exclude out-of-range conversions and `INT64_MIN`. The parser's successful output is precisely the ordered sequence of clauses it has constructed. The theorem uses that sequence as F; it does not formally characterize every permissible DIMACS text or error path. The top-level code prints SAT/UNSAT only after a normal `solve` return. Exceptions produce an error or UNKNOWN rather than a false success claim.

## 7. Reproduce the machine checks

On Linux with Python 3 and `libz3` installed, execute `python3 verify.py`. The script writes the exact SMT-LIB obligations in `obligations/`. It proves each local implication by checking the unsatisfiability of its assumptions conjoined with the negated conclusion. The global invariants are assembled by the explicit inductions in this document. Free symbolic indices and arrays are not enumerated or bounded by a fixed arena size. The SMT solver is not called by `MUMUP_solver.cpp`.

The SMT models are hand-written and independently reviewable, not automatically extracted from the C++ source. A fully mechanically checked native proof would still need verified parsing/translation to a formal C++ semantics or a certified compiler pipeline, a mechanized version of the inductive refinement and library contracts, and validation of the trusted proof-checking chain. It would not imply P=NP or the claimed linear runtime bound. The attached solver has not been altered to introduce any external SAT solver.

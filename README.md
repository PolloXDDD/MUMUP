# MUMUP ALPHA O

This repository tracks the formal verification of the C++17 port of
`MUMUP.unifiedDecision` from Lean 4. The supplied solver is unchanged.
Lean now verifies the execution of `solve` in the repository's formal
C++17 fragment. It assumes a valid in-memory CNF, 64-bit indices, the
stated per-container space, successful allocations, and disabled resource
limits. The proof covers either audit setting. The connection to the
library implementation and compiler remains a separate trust boundary.

## What has been checked

* [The Lean model](Certificate/Model.lean) proves total correctness of the
  arena-based decision procedure on valid CNFs. Its dependencies cover node
  uniqueness, topological order, the explicit traversal stack, compression,
  projection, and the ordered reduction pipeline.
* [The C++ development](Certificate/Cpp) defines an operational semantics
  for the fragment used in the solver. The bodies of 24 functions have been
  extracted and checked against Clang's tokens. [The layout proof](Certificate/Cpp/File.lean)
  connects all 2,431 core tokens, including aliases, class declarations and
  the constructor, to the actual source text via Lean's `include_str`.
  Lean checks the execution
  of [interning](Certificate/Cpp/Intern.lean),
  [constant folding](Certificate/Cpp/Combine.lean), the
  [unbounded traversal loop](Certificate/Cpp/Rewrite.lean),
  [reverse DAG construction](Certificate/Cpp/Build.lean),
  [compression and projection](Certificate/Cpp/Project.lean),
  [auditing](Certificate/Cpp/Audit.lean), [topological evaluation](Certificate/Cpp/Evaluate.lean),
  and [the decision loop](Certificate/Cpp/Decide.lean) under explicit
  arena and capacity preconditions. The [cleaning loop](Certificate/Cpp/Clean.lean)
  and [both pair reductions](Certificate/Cpp/Pair.lean) are checked. The [triangle
  stage](Certificate/Cpp/Triangle.lean) completes [the ordered reduction](Certificate/Cpp/Reduction.lean).
* [The source theorems](Certificate/Cpp/Solve.lean) prove that both calls
  to `decide` finish and `solve` returns exactly `MUMUP.unifiedDecision`.
  See `MUMUP.Native.Cpp.total_correct` for the signed input theorem and
  `required` for its sufficient space bound. The bound counts elements of
  each container, without modeling total allocated bytes.
* [The logs](logs) record the original Lean file running with Mathlib,
  the model build, and local SMT and LLVM checks. Those local checks do not
  establish whole-program equivalence.
* [Counterexamples](Certificate/Witnesses.lean) show why decision correctness
  cannot rely on the reduction alone preserving satisfiability. Both branches
  of the original decision procedure check the original input.

## Quick start

Build and run the supplied native solver on a DIMACS file.

```sh
g++ -std=c++17 -O2 MUMUP_solver.cpp -o mumup
printf 'p cnf 1 1\n1 0\n' | ./mumup --audit
```

SAT exits with code 10 and UNSAT with code 20.

With Lean 4.37.0 installed, check the model, token proof, and source execution theorems.

```sh
lake build
lake build Certificate.Cpp.Tokens
```

The submitted Lean sources and verification artifacts are preserved in
[original](original). See [Certificate.lean](Certificate.lean) for the
current default proof target.

# MUMUP ALPHA O — Codex handoff

Primary files: MUMUP ALPHA O.lean, MUMUP_solver.cpp. The two nested ZIPs contain previous verification work. The remaining files are supporting equivalence and benchmark artifacts.

Task: Complete a mechanically checked refinement proof of the actual native C++17 solver against MUMUP.unifiedDecision in Lean 4. Verify the DAG invariant, container and memory semantics, index bounds, reductions, substitution, projection, compression, termination and absence of undefined behavior under explicit preconditions. Reuse the SMT and LLVM obligations where appropriate. Preserve the original algorithm; no DPLL, CDCL, brute-force replacement or external SAT solver at runtime. Do not use sorry, unjustified axioms or assume the intended equivalence. Distinguish bounded testing from universal proofs. Document all open obligations, tool versions, assumptions and reproducible commands.

Status: previous work is partial; full native C++17 semantic certification has not been established. The Lean equivalence addendum has not been compiled in the previous environment. Benchmarks do not establish a universal linear-time bound.

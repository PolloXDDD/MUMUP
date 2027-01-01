# MUMUP ALPHA O — native IR refinement checks

## Status
This package checks the actual optimized LLVM IR produced from four scalar routines in the unchanged MUMUP_solver.cpp. It is **not** an integral formal C++17 certification. No claim is made that the parser, library implementations, dynamic arena, stack loop, solver loop, compiler or executable have been universally certified.

## Reproduce
Use Linux x86-64, Clang 17, Python 3, llvmlite and libz3. Run `python3 verify_native_ir.py`. The script recompiles the wrappers, parses and verifies the module with llvmlite, enumerates the acyclic control-flow paths, translates the supported instructions to fixed-width SMT bitvectors and checks path coverage and agreement with the specification on each path. Unknown instructions and cycles cause failure. The script assumes initialized non-poison inputs and, for native_valid, a live Arena object and its initialized n field at the ABI offset used by the generated IR. Native_var excludes INT64_MIN, as the DIMACS parser does. The script is a small custom translator, not independently certified. LLVM compilation and the SMT engine are trusted. The exact compiled functions use no flagged arithmetic other than the modeled abs poison condition.

The original solver is copied unchanged, and the wrappers call its own routines. `-fno-access-control` exposes private Arena::valid only for the verification wrapper, not the ordinary solver build. `verification.txt` records the 15 actual UNSAT checks and hashes. The `smt` directory contains the generated obligations. `native.ll` is the actual compiled module. The result is a machine-checked refinement of these four routines under the stated semantics, not a proof of every C++ statement.

## Remaining proof obligations for integral certification
1. Mechanize the finite-map and vector representation, ownership, lifetimes, exceptions, allocation failure and integer bounds for the actual native implementation.
2. Mechanize Arena::intern, smart, compressed, rewrite, build, project, evaluate, decide, and solve using loop invariants and well-founded induction, rather than separate handwritten SMT models. Prove exact refinement to the Lean definitions for every admitted CNF and normal completion, with explicit resource-failure behavior.
3. Mechanize the reduction pipeline and parser, including their library calls, and the correspondence of the top-level reported result. Define the DIMACS grammar and accepted input domain.
4. Use a formal source-language semantics covering the relevant C++17 subset and library operations, or a verified translation and operational semantics, then prove its connection to the native implementation. A compiler-level theorem would also need a verified compiler or translation validation. This environment has no complete such verification pipeline.

The earlier 38 SMT obligations in MUMUP_native_verification remain separate, abstract-model checks. Neither those nor the new 15 checks establish a linear runtime bound.

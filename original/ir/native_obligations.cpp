#define main mumup_main
#include "MUMUP_solver.cpp"
#undef main
extern "C" Id native_var(Lit x) { return var(x); }
extern "C" bool native_eq(unsigned t,Id a,Id b,unsigned u,Id c,Id d) { return Key{t,a,b} == Key{u,c,d}; }
extern "C" bool native_lt(unsigned t,Id a,Id b,unsigned u,Id c,Id d) { return Key{t,a,b} < Key{u,c,d}; }
extern "C" bool native_valid(const Arena* arena,unsigned t,Id a,Id b,Id id) { return arena->valid(Key{t,a,b},id); }

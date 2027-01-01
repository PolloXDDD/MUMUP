-- Generated from MUMUP_solver.cpp by scripts/frontend.py.
import Certificate.Cpp.Statement
namespace MUMUP.Native.Cpp.Source
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

-- MUMUP_solver.cpp L30–32
def f_check : Stmt (Fn.args .check) .unit :=
  (.block (.branch (.zero .expired) (.throwE .timeout) .skip))

-- MUMUP_solver.cpp L34–34
def f_var : Stmt (Fn.args .var) .num :=
  (.block (.ret (.expr (.unary .toId (.ite (.binary .ltL (.localVar .here) (.zero (.int 0))) (.unary .neg (.localVar .here)) (.localVar .here))))))

-- MUMUP_solver.cpp L35–35
def f_has : Stmt (Fn.args .has) .bool :=
  (.block (.ret (.expr (.binary .findElt (.localVar .here) (.localVar (.up .here))))))

def body_37_67 : Stmt [("x",.lit),("taut",.bool),("c",.clause),("r",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.block (.seq (.mut (.call (.tick (.localVar (.up (.up (.up (.up (.up .here)))))))))
  (.branch (.call .has (.cons (.localVar (.up (.up .here))) (.cons (.unary .neg (.localVar .here)) .nil))) (.block (.seq (.mut (.assign (.up .here) (.zero (.bit true))))
  .brk)) .skip)))

def body_37_34 : Stmt [("c",.clause),("r",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.block (.decl (t := .bool) .normal "taut" (.expr (.zero (.bit false)))
  (.seq (.iter "x" (.literals (.localVar (.up .here))) body_37_67)
  (.branch (.unary .notB (.localVar .here)) (.mut (.pushC (.up (.up .here)) (.localVar (.up .here)))) .skip))))

-- MUMUP_solver.cpp L36–40
def f_clean : Stmt (Fn.args .clean) .cnf :=
  (.block (.decl (t := .cnf) .implicitInit "r" (.expr (.zero .emptyF))
  (.seq (.iter "c" (.clauses (.localVar (.up .here))) body_37_34)
  (.ret (.expr (.localVar .here))))))

def body_47_21 : Stmt [("j",.lit),("best",.num),("i",.lit),("q",.clause),("p",.clause),("f",.cnf),("equal",.bool),("b",.budget)] .cnf :=
  (.block (.seq (.mut (.call (.tick (.localVar (.up (.up (.up (.up (.up (.up (.up .here)))))))))))
  (.branch (.conj (.conj (.conj (.binary .neN (.call .var (.cons (.localVar .here) .nil)) (.call .var (.cons (.localVar (.up (.up .here))) .nil))) (.unary .par (.ite (.localVar (.up (.up (.up (.up (.up (.up .here))))))) (.binary .ltL (.localVar .here) (.zero (.int 0))) (.binary .gtL (.localVar .here) (.zero (.int 0)))))) (.call .has (.cons (.localVar (.up (.up (.up .here)))) (.cons (.unary .neg (.localVar .here)) .nil)))) (.unary .par (.disj (.unary .notN (.localVar (.up .here))) (.binary .ltN (.call .var (.cons (.localVar .here) .nil)) (.localVar (.up .here)))))) (.mut (.assign (.up .here) (.call .var (.cons (.localVar .here) .nil)))) .skip)))

def body_49_53 : Stmt [("x",.lit),("r",.cnf),("best",.num),("i",.lit),("q",.clause),("p",.clause),("f",.cnf),("equal",.bool),("b",.budget)] .cnf :=
  (.block (.seq (.mut (.call (.tick (.localVar (.up (.up (.up (.up (.up (.up (.up (.up .here))))))))))))
  (.branch (.binary .eqN (.call .var (.cons (.localVar .here) .nil)) (.call .var (.cons (.localVar (.up (.up (.up .here)))) .nil))) (.block (.decl (t := .lit) .normal "v" (.expr (.unary .toLit (.localVar (.up (.up .here)))))
  (.seq (.mut (.assign (.up .here) (.unary .par (.ite (.binary .gtL (.localVar (.up .here)) (.zero (.int 0))) (.localVar .here) (.unary .neg (.localVar .here))))))
  (.branch (.unary .notB (.localVar (.up (.up (.up (.up (.up (.up (.up (.up .here)))))))))) (.mut (.assign (.up .here) (.unary .neg (.localVar (.up .here))))) .skip)))) .skip)))

def body_44_68 : Stmt [("i",.lit),("q",.clause),("p",.clause),("f",.cnf),("equal",.bool),("b",.budget)] .cnf :=
  (.block (.seq (.branch (.disj (.binary .leL (.localVar .here) (.zero (.int 0))) (.unary .notB (.call .has (.cons (.localVar (.up .here)) (.cons (.unary .neg (.localVar .here)) .nil))))) .cont .skip)
  (.decl (t := .num) .normal "best" (.expr (.zero (.num 0)))
  (.seq (.iter "j" (.literals (.localVar (.up (.up (.up .here))))) body_47_21)
  (.branch (.unary .nz (.localVar .here)) (.block (.decl (t := .cnf) .normal "r" (.expr (.localVar (.up (.up (.up (.up .here))))))
  (.seq (.mutLits "c" "x" .here body_49_53)
  (.ret (.expr (.call .clean (.cons (.localVar .here) (.cons (.localVar (.up (.up (.up (.up (.up (.up (.up .here)))))))) .nil)))))))) .skip)))))

def body_44_45 : Stmt [("q",.clause),("p",.clause),("f",.cnf),("equal",.bool),("b",.budget)] .cnf :=
  (.block (.seq (.mut (.call (.tick (.localVar (.up (.up (.up (.up .here))))))))
  (.iter "i" (.literals (.localVar (.up .here))) body_44_68)))

def body_44_25 : Stmt [("p",.clause),("f",.cnf),("equal",.bool),("b",.budget)] .cnf :=
  (.iter "q" (.clauses (.localVar (.up .here))) body_44_45)

-- MUMUP_solver.cpp L43–52
def f_pair : Stmt (Fn.args .pair) .cnf :=
  (.block (.seq (.iter "p" (.clauses (.localVar .here)) body_44_25)
  (.ret (.expr (.localVar .here)))))

def body_57_46 : Stmt [("x",.lit),("k",.num),("occurrences",.table),("c",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.block (.seq (.mut (.call (.tick (.localVar (.up (.up (.up (.up (.up .here)))))))))
  (.entryRef "o" (.up (.up .here)) (.call .var (.cons (.localVar .here) .nil))
  (.branch (.binary .gtL (.localVar (.up .here)) (.zero (.int 0))) (.block (.branch (.disj (.unary .notN (.unary (.ocCount true) (.localVar .here))) (.binary .neN (.unary (.ocLast true) (.localVar .here)) (.localVar (.up (.up .here))))) (.block (.seq (.mut (.inc .here true))
  (.mut (.last .here true (.localVar (.up (.up .here))))))) .skip)) (.branch (.disj (.unary .notN (.unary (.ocCount false) (.localVar .here))) (.binary .neN (.unary (.ocLast false) (.localVar .here)) (.localVar (.up (.up .here))))) (.block (.seq (.mut (.inc .here false))
  (.mut (.last .here false (.localVar (.up (.up .here))))))) .skip)))))

def body_57_31 : Stmt [("k",.num),("occurrences",.table),("c",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.iter "x" (.literals (.binary .clause (.localVar (.up (.up .here))) (.localVar .here))) body_57_46)

def body_61_36 : Stmt [("x",.lit),("r",.clause),("o",.occ),("i",.num),("occurrences",.table),("c",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.branch (.binary .neN (.call .var (.cons (.localVar .here) .nil)) (.localVar (.up (.up (.up .here))))) (.mut (.pushLit (.up .here) (.localVar .here))) .skip)

def body_62_27 : Stmt [("x",.lit),("r",.clause),("o",.occ),("i",.num),("occurrences",.table),("c",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.branch (.binary .neN (.call .var (.cons (.localVar .here) .nil)) (.localVar (.up (.up (.up .here))))) (.mut (.pushLit (.up .here) (.localVar .here))) .skip)

def body_63_46 : Stmt [("k",.num),("out",.cnf),("r",.clause),("o",.occ),("i",.num),("occurrences",.table),("c",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.branch (.conj (.binary .neN (.localVar .here) (.unary (.ocLast true) (.localVar (.up (.up (.up .here)))))) (.binary .neN (.localVar .here) (.unary (.ocLast false) (.localVar (.up (.up (.up .here))))))) (.mut (.pushC (.up .here) (.binary .clause (.localVar (.up (.up (.up (.up (.up (.up .here))))))) (.localVar .here)))) .skip)

def body_60_32 : Stmt [("o",.occ),("i",.num),("occurrences",.table),("c",.cnf),("f",.cnf),("b",.budget)] .cnf :=
  (.branch (.conj (.binary .eqN (.unary (.ocCount true) (.localVar .here)) (.zero (.num 1))) (.binary .eqN (.unary (.ocCount false) (.localVar .here)) (.zero (.num 1)))) (.block (.decl (t := .clause) .implicitInit "r" (.expr (.zero .emptyC))
  (.seq (.iter "x" (.literals (.binary .clause (.localVar (.up (.up (.up (.up .here))))) (.unary (.ocLast true) (.localVar (.up .here))))) body_61_36)
  (.seq (.iter "x" (.literals (.binary .clause (.localVar (.up (.up (.up (.up .here))))) (.unary (.ocLast false) (.localVar (.up .here))))) body_62_27)
  (.decl (t := .cnf) .braces "out" (.expr (.unary .singleC (.localVar .here)))
  (.seq (.iter "k" (.below (.unary .sizeF (.localVar (.up (.up (.up (.up (.up .here)))))))) body_63_46)
  (.ret (.expr (.call .clean (.cons (.localVar .here) (.cons (.localVar (.up (.up (.up (.up (.up (.up (.up .here)))))))) .nil))))))))))) .skip)

-- MUMUP_solver.cpp L53–65
def f_triangle : Stmt (Fn.args .triangle) .cnf :=
  (.block (.decl (t := .cnf) .normal "c" (.expr (.call .clean (.cons (.localVar .here) (.cons (.localVar (.up .here)) .nil))))
  (.seq (.localType .occ)
  (.decl (t := .table) .implicitInit "occurrences" (.expr (.zero .emptyMap))
  (.seq (.iter "k" (.below (.unary .sizeF (.localVar (.up .here)))) body_57_31)
  (.seq (.entries "i" "o" .here body_60_32)
  (.ret (.expr (.localVar (.up .here))))))))))

-- MUMUP_solver.cpp L66–66
def f_reduce : Stmt (Fn.args .reduce) .cnf :=
  (.block (.ret (.expr (.call .triangle (.cons (.call .pair (.cons (.call .pair (.cons (.localVar .here) (.cons (.zero (.bit false)) (.cons (.localVar (.up .here)) .nil)))) (.cons (.zero (.bit true)) (.cons (.localVar (.up .here)) .nil)))) (.cons (.localVar (.up .here)) .nil))))))

-- MUMUP_solver.cpp L69–69
def f_less : Stmt (Fn.args .less) .bool :=
  (.block (.ret (.expr (.binary .lessTuple (.localVar .here) (.localVar (.up .here))))))

-- MUMUP_solver.cpp L70–70
def f_eq : Stmt (Fn.args .eq) .bool :=
  (.block (.ret (.expr (.conj (.conj (.binary .eqN (.unary .tag (.localVar .here)) (.unary .tag (.localVar (.up .here)))) (.binary .eqN (.unary .a (.localVar .here)) (.unary .a (.localVar (.up .here))))) (.binary .eqN (.unary .b (.localVar .here)) (.unary .b (.localVar (.up .here))))))))

-- MUMUP_solver.cpp L76–76
def f_require : Stmt (Fn.args .require) .unit :=
  (.block (.branch (.unary .notB (.localVar .here)) (.throwE .logic) .skip))

-- MUMUP_solver.cpp L77–82
def f_valid : Stmt (Fn.args .valid) .bool :=
  (.block (.switch true (.unary .tag (.localVar .here)) (.ret (.expr (.conj (.binary .leN (.unary .a (.localVar .here)) (.zero (.num 1))) (.binary .eqN (.unary .b (.localVar .here)) (.zero (.num 0)))))) (.ret (.expr (.conj (.conj (.binary .geN (.unary .a (.localVar .here)) (.zero (.num 1))) (.binary .leN (.unary .a (.localVar .here)) (.zero .vars))) (.binary .leN (.unary .b (.localVar .here)) (.zero (.num 1)))))) .skip (.ret (.expr (.conj (.binary .ltN (.unary .a (.localVar .here)) (.localVar (.up .here))) (.binary .ltN (.unary .b (.localVar .here)) (.localVar (.up .here)))))) (.ret (.expr (.zero (.bit false))))))

-- MUMUP_solver.cpp L83–92
def f_intern : Stmt (Fn.args .intern) .num :=
  (.block (.seq (.mut (.call (.tick (.zero .budget))))
  (.seq (.mut (.call (.call .require (.cons (.call .valid (.cons (.localVar .here) (.cons (.zero .sizeNodes) .nil))) .nil))))
  (.seq (.mut (.call (.call .require (.cons (.binary .eqN (.zero .sizeIndex) (.zero .sizeNodes)) .nil))))
  (.decl (t := .it) .autoVar "it" (.expr (.unary .find (.localVar .here)))
  (.seq (.branch (.unary .hit (.localVar .here)) (.block (.seq (.mut (.call (.call .require (.cons (.conj (.binary .ltN (.unary .itSecond (.localVar .here)) (.zero .sizeNodes)) (.call .eq (.cons (.unary .node (.unary .itSecond (.localVar .here))) (.cons (.localVar (.up .here)) .nil)))) .nil))))
  (.ret (.expr (.unary .itSecond (.localVar .here)))))) .skip)
  (.seq (.branch (.conj (.unary .nz (.zero .maxNodes)) (.binary .geN (.zero .sizeNodes) (.zero .maxNodes))) (.throwE .limit) .skip)
  (.decl (t := .num) .normal "id" (.expr (.zero .sizeNodes))
  (.seq (.mut (.pushNode (.localVar (.up (.up .here)))))
  (.seq (.tryRethrow (.block (.decl (t := .insertion) .autoVar "r" (.expr (.binary .ins (.localVar (.up (.up .here))) (.localVar .here)))
  (.mut (.call (.call .require (.cons (.conj (.unary .second (.localVar .here)) (.binary .eqN (.unary .itSecond (.unary .first (.localVar .here))) (.localVar (.up .here)))) .nil)))))) .popNode)
  (.seq (.mut (.call (.call .require (.cons (.binary .eqN (.zero .sizeIndex) (.zero .sizeNodes)) .nil))))
  (.ret (.expr (.localVar .here))))))))))))))

-- MUMUP_solver.cpp L93–93
def f_constant : Stmt (Fn.args .constant) .num :=
  (.block (.ret (.expr (.call .intern (.cons (.key (.zero (.num 0)) (.unary .fromBool (.localVar .here)) (.zero (.num 0))) .nil)))))

-- MUMUP_solver.cpp L94–94
def f_atom : Stmt (Fn.args .atom) .num :=
  (.block (.ret (.expr (.call .intern (.cons (.key (.zero (.num 1)) (.call .var (.cons (.localVar .here) .nil)) (.unary .fromBool (.binary .gtL (.localVar .here) (.zero (.int 0))))) .nil)))))

-- MUMUP_solver.cpp L95–102
def f_smart : Stmt (Fn.args .smart) .num :=
  (.block (.decl (t := .key) .normal "a" (.expr (.unary .atNode (.localVar (.up .here))))
  (.decl (t := .key) .comma "b" (.expr (.unary .atNode (.localVar (.up (.up (.up .here))))))
  (.seq (.mut (.call (.call .require (.cons (.disj (.binary .eqN (.localVar (.up (.up .here))) (.zero (.num 2))) (.binary .eqN (.localVar (.up (.up .here))) (.zero (.num 3)))) .nil))))
  (.decl (t := .num) .normal "absorbing" (.expr (.unary .implicitNum (.unary .par (.binary .eqN (.localVar (.up (.up .here))) (.zero (.num 3))))))
  (.seq (.branch (.conj (.binary .eqN (.unary .tag (.localVar (.up (.up .here)))) (.zero (.num 0))) (.binary .eqN (.unary .a (.localVar (.up (.up .here)))) (.localVar .here))) (.ret (.expr (.localVar (.up (.up (.up (.up .here))))))) .skip)
  (.seq (.branch (.conj (.binary .eqN (.unary .tag (.localVar (.up .here))) (.zero (.num 0))) (.binary .eqN (.unary .a (.localVar (.up .here))) (.localVar .here))) (.ret (.expr (.localVar (.up (.up (.up (.up (.up .here)))))))) .skip)
  (.seq (.branch (.binary .eqN (.unary .tag (.localVar (.up (.up .here)))) (.zero (.num 0))) (.ret (.expr (.localVar (.up (.up (.up (.up (.up .here)))))))) .skip)
  (.seq (.branch (.binary .eqN (.unary .tag (.localVar (.up .here))) (.zero (.num 0))) (.ret (.expr (.localVar (.up (.up (.up (.up .here))))))) .skip)
  (.ret (.expr (.call .intern (.cons (.key (.localVar (.up (.up (.up .here)))) (.localVar (.up (.up (.up (.up .here))))) (.localVar (.up (.up (.up (.up (.up .here))))))) .nil)))))))))))))

-- MUMUP_solver.cpp L103–107
def f_compressed : Stmt (Fn.args .compressed) .num :=
  (.block (.seq (.mut (.call (.tick (.zero .budget))))
  (.seq (.branch (.binary .eqN (.localVar (.up .here)) (.localVar (.up (.up .here)))) (.ret (.expr (.localVar (.up .here)))) .skip)
  (.decl (t := .key) .normal "a" (.expr (.unary .atNode (.localVar (.up .here))))
  (.decl (t := .key) .comma "b" (.expr (.unary .atNode (.localVar (.up (.up (.up .here))))))
  (.seq (.branch (.conj (.conj (.conj (.binary .eqN (.unary .tag (.localVar (.up .here))) (.zero (.num 1))) (.binary .eqN (.unary .tag (.localVar .here)) (.zero (.num 1)))) (.binary .eqN (.unary .a (.localVar (.up .here))) (.unary .a (.localVar .here)))) (.binary .neN (.unary .b (.localVar (.up .here))) (.unary .b (.localVar .here)))) (.ret (.expr (.call .constant (.cons (.binary .eqN (.localVar (.up (.up .here))) (.zero (.num 3))) .nil)))) .skip)
  (.ret (.expr (.call .smart (.cons (.localVar (.up (.up .here))) (.cons (.localVar (.up (.up (.up .here)))) (.cons (.localVar (.up (.up (.up (.up .here))))) .nil))))))))))))

def body_113_30 : Stmt [("result",.num),("stack",.stack),("root",.num),("i",.num),("value",.bool),("substitution",.bool)] .num :=
  (.block (.seq (.mut (.call (.tick (.zero .budget))))
  (.decl (t := .ref) .reference "f" (.expr (.unary .top (.localVar (.up .here))))
  (.decl (t := .key) .normal "k" (.expr (.unary .atNode (.unary .frameId (.binary .frameAt (.localVar (.up (.up .here))) (.localVar .here)))))
  (.branch (.binary .ltN (.unary .tag (.localVar .here)) (.zero (.num 2))) (.block (.seq (.mut (.assign (.up (.up .here)) (.ite (.unary .par (.conj (.conj (.localVar (.up (.up (.up (.up (.up (.up (.up .here)))))))) (.binary .eqN (.unary .tag (.localVar .here)) (.zero (.num 1)))) (.binary .eqN (.unary .a (.localVar .here)) (.localVar (.up (.up (.up (.up (.up .here))))))))) (.call .constant (.cons (.ite (.unary .nz (.unary .b (.localVar .here))) (.localVar (.up (.up (.up (.up (.up (.up .here))))))) (.unary .notB (.localVar (.up (.up (.up (.up (.up (.up .here))))))))) .nil)) (.unary .frameId (.binary .frameAt (.localVar (.up (.up (.up .here)))) (.localVar (.up .here)))))))
  (.mut (.popFrame (.up (.up (.up .here))))))) (.branch (.binary .eqN (.unary .phase (.binary .frameAt (.localVar (.up (.up (.up .here)))) (.localVar (.up .here)))) (.zero (.num 0))) (.block (.seq (.mut (.frame (.up (.up (.up .here))) (.up .here) true (.zero (.num 1))))
  (.mut (.pushFrame (.up (.up (.up .here))) (.frame (.unary .a (.localVar .here)) (.zero (.num 0)) (.zero (.num 0))))))) (.branch (.binary .eqN (.unary .phase (.binary .frameAt (.localVar (.up (.up (.up .here)))) (.localVar (.up .here)))) (.zero (.num 1))) (.block (.seq (.mut (.frame (.up (.up (.up .here))) (.up .here) false (.localVar (.up (.up .here)))))
  (.seq (.mut (.frame (.up (.up (.up .here))) (.up .here) true (.zero (.num 2))))
  (.mut (.pushFrame (.up (.up (.up .here))) (.frame (.unary .b (.localVar .here)) (.zero (.num 0)) (.zero (.num 0)))))))) (.block (.seq (.mut (.assign (.up (.up .here)) (.call .compressed (.cons (.unary .tag (.localVar .here)) (.cons (.unary .left (.binary .frameAt (.localVar (.up (.up (.up .here)))) (.localVar (.up .here)))) (.cons (.localVar (.up (.up .here))) .nil))))))
  (.mut (.popFrame (.up (.up (.up .here))))))))))))))

-- MUMUP_solver.cpp L110–120
def f_rewrite : Stmt (Fn.args .rewrite) .num :=
  (.block (.seq (.localType .frame)
  (.decl (t := .stack) .braces "stack" (.expr (.unary .initStack (.frame (.localVar .here) (.zero (.num 0)) (.zero (.num 0)))))
  (.decl (t := .num) .normal "result" (.expr (.zero (.num 0)))
  (.seq (.whileDo (.unary .notB (.unary .endStack (.localVar (.up .here)))) body_113_30)
  (.ret (.expr (.localVar .here))))))))

def body_125_32 : Stmt [("j",.num),("values",.bytes),("root",.num),("assignment",.assignment)] .bool :=
  (.block (.seq (.mut (.call (.tick (.zero .budget))))
  (.decl (t := .key) .normal "k" (.expr (.unary .node (.localVar .here)))
  (.switch false (.unary .tag (.localVar .here)) (.seq (.mut (.storeByte (.up (.up .here)) (.localVar (.up .here)) (.unary .nz (.unary .a (.localVar .here)))))
  .brk) (.seq (.mut (.storeByte (.up (.up .here)) (.localVar (.up .here)) (.binary .eqB (.unary .par (.ite (.unary .nonnull (.localVar (.up (.up (.up (.up .here)))))) (.unary .boolCopy (.binary .bitAt (.localVar (.up (.up (.up (.up .here))))) (.unary .a (.localVar .here)))) (.zero (.bit false)))) (.unary .toBool (.unary .b (.localVar .here))))))
  .brk) (.seq (.mut (.storeByte (.up (.up .here)) (.localVar (.up .here)) (.conj (.binary .byte (.localVar (.up (.up .here))) (.unary .a (.localVar .here))) (.binary .byte (.localVar (.up (.up .here))) (.unary .b (.localVar .here))))))
  .brk) (.seq (.mut (.storeByte (.up (.up .here)) (.localVar (.up .here)) (.disj (.binary .byte (.localVar (.up (.up .here))) (.unary .a (.localVar .here))) (.binary .byte (.localVar (.up (.up .here))) (.unary .b (.localVar .here))))))
  .brk) (.throwE .badTag)))))

-- MUMUP_solver.cpp L121–132
def f_evaluate : Stmt (Fn.args .evaluate) .bool :=
  (.block (.decl (t := .bytes) .directInit "values" (.expr (.unary .initBytes (.binary .plus (.localVar .here) (.zero (.num 1)))))
  (.seq (.iter "j" (.through false (.localVar (.up .here))) body_125_32)
  (.ret (.expr (.binary .byte (.localVar .here) (.localVar (.up .here))))))))

def body_137_39 : Stmt [("j",.num)] .unit :=
  (.block (.decl (t := .key) .normal "k" (.expr (.unary .node (.localVar .here)))
  (.seq (.mut (.call (.call .require (.cons (.call .valid (.cons (.localVar .here) (.cons (.localVar (.up .here)) .nil))) .nil))))
  (.decl (t := .it) .autoVar "it" (.expr (.unary .find (.localVar .here)))
  (.mut (.call (.call .require (.cons (.conj (.unary .hit (.localVar .here)) (.binary .eqN (.unary .itSecond (.localVar .here)) (.localVar (.up (.up .here))))) .nil))))))))

-- MUMUP_solver.cpp L135–139
def f_invariant : Stmt (Fn.args .invariant) .unit :=
  (.block (.seq (.mut (.call (.call .require (.cons (.binary .eqN (.zero .sizeIndex) (.zero .sizeNodes)) .nil))))
  (.iter "j" (.below (.zero .sizeNodes)) body_137_39)))

def body_142_53 : Stmt [("l",.lit),("r",.num),("c",.clause),("root",.num),("f",.cnf)] .num :=
  (.mut (.assign (.up .here) (.call .smart (.cons (.zero (.num 3)) (.cons (.call .atom (.cons (.unary .derefL (.localVar .here)) .nil)) (.cons (.localVar (.up .here)) .nil))))))

def body_141_47 : Stmt [("c",.clause),("root",.num),("f",.cnf)] .num :=
  (.block (.decl (t := .num) .normal "r" (.expr (.call .constant (.cons (.zero (.bit false)) .nil)))
  (.seq (.iter "l" (.revLits (.localVar (.up .here))) body_142_53)
  (.mut (.assign (.up (.up .here)) (.call .smart (.cons (.zero (.num 2)) (.cons (.localVar .here) (.cons (.localVar (.up (.up .here))) .nil)))))))))

-- MUMUP_solver.cpp L140–143
def f_build : Stmt (Fn.args .build) .num :=
  (.block (.decl (t := .num) .normal "root" (.expr (.call .constant (.cons (.zero (.bit true)) .nil)))
  (.seq (.iter "c" (.revClauses (.localVar (.up .here))) body_141_47)
  (.ret (.expr (.localVar .here))))))

-- MUMUP_solver.cpp L144–144
def f_compress : Stmt (Fn.args .compress) .num :=
  (.block (.ret (.expr (.call .rewrite (.cons (.localVar .here) (.cons (.zero (.num 0)) (.cons (.zero (.bit false)) (.cons (.zero (.bit false)) .nil))))))))

-- MUMUP_solver.cpp L145–145
def f_project : Stmt (Fn.args .project) .num :=
  (.block (.decl (t := .num) .normal "p" (.expr (.call .rewrite (.cons (.localVar .here) (.cons (.localVar (.up .here)) (.cons (.zero (.bit false)) (.cons (.zero (.bit true)) .nil))))))
  (.decl (t := .num) .comma "q" (.expr (.call .rewrite (.cons (.localVar (.up .here)) (.cons (.localVar (.up (.up .here))) (.cons (.zero (.bit true)) (.cons (.zero (.bit true)) .nil))))))
  (.ret (.expr (.call .compressed (.cons (.zero (.num 3)) (.cons (.localVar (.up .here)) (.cons (.localVar .here) .nil)))))))))

def body_147_29 : Stmt [("i",.num),("e",.num),("f",.cnf)] .bool :=
  (.block (.seq (.mut (.assign (.up .here) (.call .project (.cons (.localVar (.up .here)) (.cons (.localVar .here) .nil)))))
  (.branch (.zero .audit) (.mut (.call (.call .invariant .nil))) .skip)))

-- MUMUP_solver.cpp L146–148
def f_decide : Stmt (Fn.args .decide) .bool :=
  (.block (.decl (t := .num) .normal "e" (.expr (.call .compress (.cons (.call .build (.cons (.localVar .here) .nil)) .nil)))
  (.seq (.branch (.zero .audit) (.mut (.call (.call .invariant .nil))) .skip)
  (.seq (.iter "i" (.through true (.zero .vars)) body_147_29)
  (.seq (.mut (.call (.call .invariant .nil)))
  (.ret (.expr (.evaluateDefault (.localVar .here)))))))))

-- MUMUP_solver.cpp L150–155
def f_solve : Stmt (Fn.args .solve) .bool :=
  (.block (.decl (t := .cnf) .normal "reduced" (.expr (.call .reduce (.cons (.unary .inF (.localVar .here)) (.cons (.localVar (.up .here)) .nil))))
  (.decl (t := .instanceA) .directInit "red" (.expr (.binary .newArena (.unary .inN (.localVar (.up .here))) (.localVar (.up (.up .here)))))
  (.decl (t := .bool) .normal "test" (.decideOn .here (.localVar (.up .here)))
  (.decl (t := .instanceA) .directInit "orig" (.expr (.binary .newArena (.unary .inN (.localVar (.up (.up (.up .here))))) (.localVar (.up (.up (.up (.up .here)))))))
  (.branch (.localVar (.up .here)) (.ret (.decideOn .here (.unary .inF (.localVar (.up (.up (.up (.up .here)))))))) (.ret (.decideOn .here (.unary .inF (.localVar (.up (.up (.up (.up .here))))))))))))))

def program : Program
  | .check => f_check
  | .var => f_var
  | .has => f_has
  | .clean => f_clean
  | .pair => f_pair
  | .triangle => f_triangle
  | .reduce => f_reduce
  | .less => f_less
  | .eq => f_eq
  | .require => f_require
  | .valid => f_valid
  | .intern => f_intern
  | .constant => f_constant
  | .atom => f_atom
  | .smart => f_smart
  | .compressed => f_compressed
  | .rewrite => f_rewrite
  | .evaluate => f_evaluate
  | .invariant => f_invariant
  | .build => f_build
  | .compress => f_compress
  | .project => f_project
  | .decide => f_decide
  | .solve => f_solve

end MUMUP.Native.Cpp.Source

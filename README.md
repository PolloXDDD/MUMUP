# MUMUP ALPHA O

Certificación de equivalencia en curso. El solver de entrada se conserva en
`MUMUP_solver.cpp` y las fuentes Lean y artefactos de partida en `original/`.

## Estado de este primer guardado

* El modelo de arena, sus transformaciones y el procedimiento de decisión se
  han relacionado en Lean con las definiciones de referencia. La entrada para
  ese desarrollo es `Certificate.lean`. Se compila con Lean 4.37.0 y `lake build`.
* `Certificate/Cpp/` contiene la semántica del fragmento usado por el núcleo,
  las funciones extraídas y su cotejo con los tokens de Clang. Las pruebas de
  ejecución de los cuerpos C++ están en desarrollo.
* `logs/` contiene comprobaciones parciales, incluida la ejecución de la fuente
  Lean completa con Mathlib. Las comprobaciones SMT y LLVM tienen alcance local.
* `Certificate/Witnesses.lean` recoge contraejemplos importantes. En particular,
  una reducción por sí sola puede perder satisfacibilidad. La decisión original
  termina comprobando la entrada original en ambas ramas.

Este guardado aún no certifica la ejecución del programa completo.

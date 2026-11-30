import OMAStatements.S_oeis_a334501

open OMA.S_oeis_a334501 in
theorem OMA.disproof : ¬ (type_of% @OMA.S_oeis_a334501.main) := by
  grind [step, state, bit, Eventual, Fundamental, a, recurrence, numerator, generatingFunction]

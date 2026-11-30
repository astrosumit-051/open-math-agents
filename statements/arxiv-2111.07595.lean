import Mathlib

/-!
# He's first supercongruence conjecture

Source: https://arxiv.org/abs/2111.07595
Credit: @astrosumit-051

In 2017 B. He (Proc. Amer. Math. Soc. 145 (2017), 501-508) conjectured, equation (1.5) of the
source, that for every prime `p ≡ 3 (mod 4)`

  `Sum_{k=0}^{p-1} (6k+1) (1/2)_k^3 (1/4)_k / (k!^4 4^k) ≡ 0 (mod p^4)`,

where `(x)_k = x (x+1) ... (x+k-1)` is the rising factorial. The source says that this
conjecture was still open (the companion conjecture (1.6) had been settled by Liu), and confirms
it via a `q`-supercongruence modulo the fourth power of a cyclotomic polynomial. We state the
congruence.

Conventions: the sum is a rational number; a congruence `x ≡ 0 (mod p^4)` between rationals
means that `x = p^4 * a / b` for integers `a, b` with `p ∤ b`, i.e. `x / p^4` is `p`-integral.
Every term is `p`-integral (for `k < p`, `k!` is prime to `p` and the other denominators are
powers of `2`), so this is the usual meaning. The prime `p = 3` is included. A numerical check
for all primes `p ≡ 3 (mod 4)` below `80` finds `p`-adic valuation exactly `4` (and `5` at
`p = 3`); for primes `p ≡ 1 (mod 4)` below `80` the valuation is `1`, so the hypothesis matters.
-/

namespace OMA.S_arxiv_2111_07595

/-- The rising factorial `(x)_k = x (x+1) ... (x+k-1)`. -/
def rising (x : ℚ) (k : ℕ) : ℚ := ∏ j ∈ Finset.range k, (x + j)

/-- `Sum_{k=0}^{p-1} (6k+1) (1/2)_k^3 (1/4)_k / (k!^4 4^k)`. -/
def heSum (p : ℕ) : ℚ :=
  ∑ k ∈ Finset.range p,
    (6 * k + 1 : ℚ) * rising (1 / 2) k ^ 3 * rising (1 / 4) k / ((k.factorial : ℚ) ^ 4 * 4 ^ k)

/-- He's conjecture (1.5): the sum is `≡ 0 (mod p^4)` for every prime `p ≡ 3 (mod 4)`. -/
theorem main : ∀ p : ℕ, p.Prime → p % 4 = 3 →
    ∃ a b : ℤ, ¬ (p : ℤ) ∣ b ∧ heSum p = (p : ℚ) ^ 4 * a / b := by
  sorry

end OMA.S_arxiv_2111_07595

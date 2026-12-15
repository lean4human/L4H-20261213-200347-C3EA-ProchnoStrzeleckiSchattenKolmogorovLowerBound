import Mathlib

open scoped BigOperators Matrix.Norms.L2Operator

inductive WishpoolSchattenExponent
  | finite (p : ℝ)
  | infinity

private abbrev WishpoolSchattenMatrix (N : ℕ) := Matrix (Fin N) (Fin N) ℝ

private noncomputable def wishpoolSchattenReciprocal : WishpoolSchattenExponent → ℝ
  | .finite p => 1 / p
  | .infinity => 0

private def wishpoolSchattenAtLeast (q : ℝ) : WishpoolSchattenExponent → Prop
  | .finite p => q ≤ p
  | .infinity => True

private noncomputable def wishpoolSchattenSingularValue {N : ℕ}
    (A : WishpoolSchattenMatrix N) (j : ℕ) : ℝ :=
  ((Matrix.toEuclideanCLM (n := Fin N) (𝕜 := ℝ) A).toLinearMap.singularValues j : ℝ)

private noncomputable def wishpoolSchattenGauge {N : ℕ} :
    WishpoolSchattenExponent → WishpoolSchattenMatrix N → ℝ
  | .finite p => fun A => (∑ j ∈ Finset.range N, wishpoolSchattenSingularValue A j ^ p) ^ (1 / p)
  | .infinity => fun A => ‖A‖

private def wishpoolSchattenUnitBall (N : ℕ) (p : WishpoolSchattenExponent) :
    Set (WishpoolSchattenMatrix N) :=
  {A | wishpoolSchattenGauge p A ≤ 1}

private noncomputable def wishpoolKolmogorovNumber (N n : ℕ)
    (p : WishpoolSchattenExponent) (q : ℝ) : ℝ :=
  ⨅ F : {F : Submodule ℝ (WishpoolSchattenMatrix N) // Module.finrank ℝ F < n},
    ⨆ A : wishpoolSchattenUnitBall N p,
      ⨅ B : F.1,
        wishpoolSchattenGauge (.finite q)
          ((A : WishpoolSchattenMatrix N) - (B : WishpoolSchattenMatrix N))

def wishpool_target_prop : Prop :=
  ∀ (p : WishpoolSchattenExponent) (q : ℝ), 0 < q → q ≤ 1 → wishpoolSchattenAtLeast q p →
    ∃ c : ℝ, 0 < c ∧ ∀ N n : ℕ, 1 ≤ n → n ≤ N ^ 2 →
      c * (max 1 ((N ^ 2 - n + 1 : ℕ) / (N : ℝ))) ^ (1 / q - wishpoolSchattenReciprocal p) ≤
        wishpoolKolmogorovNumber N n p q

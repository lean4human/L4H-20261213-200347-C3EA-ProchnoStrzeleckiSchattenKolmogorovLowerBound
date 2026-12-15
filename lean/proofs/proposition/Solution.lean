-- trureturing-ref: 3b461d0bd2ce2178c3804e4a5ae7a24deeaac162
import Target
import D5.S3.Quantum.Schatten.ProchnoStrzeleckiConjecture

open D5.S3.Quantum.Schatten.ProchnoStrzeleckiConjecture

theorem wishpool_solution : wishpool_target_prop := by
  intro p q hq hqOne hqp
  cases p with
  | finite p =>
    change q ≤ p at hqp
    obtain ⟨c, hc, hLower⟩ := conjecture_one_five (p := .finite p) hq hqOne hqp
    refine ⟨c, hc, ?_⟩
    intro N n hn hnDim
    change c * (max 1 ((N ^ 2 - n + 1 : ℕ) / (N : ℝ))) ^ (1 / q - 1 / p) ≤
      kolmogorovNumber N n (.finite p) q
    exact hLower N n hn hnDim
  | infinity =>
    obtain ⟨c, hc, hLower⟩ := conjecture_one_five (p := .infty) hq hqOne True.intro
    refine ⟨c, hc, ?_⟩
    intro N n hn hnDim
    change c * (max 1 ((N ^ 2 - n + 1 : ℕ) / (N : ℝ))) ^ (1 / q - 0) ≤
      kolmogorovNumber N n .infty q
    exact hLower N n hn hnDim

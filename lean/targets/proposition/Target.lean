import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

open MeasureTheory ProbabilityTheory
open scoped BigOperators

/-- Grabsch's finite-channel reflection law in shifted inverse rates, before normalization. -/
noncomputable def NovaesStrongAbsorption.weight (M : ℕ) (γ : ℝ)
    (p : (Fin M → ℝ) × (Fin M → ℝ)) : ℝ :=
  if (∀ i, 0 ≤ p.1 i) ∧ (∀ j, 0 ≤ p.2 j ∧ p.2 j ≤ γ) then
    Real.exp (-(M : ℝ) * (∑ i, p.1 i + ∑ j, p.2 j)) *
      (∏ i, ∏ j, if i < j then (p.1 i - p.1 j) ^ 2 * (p.2 i - p.2 j) ^ 2 else 1) *
      ∏ i, ∏ j, (γ + p.1 i - p.2 j)
  else 0

/-- Normalize the density with respect to Lebesgue measure on the two channel arrays. -/
noncomputable def NovaesStrongAbsorption.law (M : ℕ) (γ : ℝ) :
    Measure ((Fin M → ℝ) × (Fin M → ℝ)) :=
  let μ := volume.withDensity (fun p => ENNReal.ofReal (NovaesStrongAbsorption.weight M γ p))
  (μ Set.univ)⁻¹ • μ

/-- Wigner delay in dwell-time units, the mean of the proper delays. -/
noncomputable def NovaesStrongAbsorption.wignerDelay (M : ℕ) (γ : ℝ)
    (p : (Fin M → ℝ) × (Fin M → ℝ)) : ℝ :=
  (M : ℝ)⁻¹ * ∑ i, 1 / (γ + p.1 i)

/-- The nth derivative of the log moment-generating function at zero. -/
noncomputable def NovaesStrongAbsorption.cumulant (M n : ℕ) (γ : ℝ) : ℝ :=
  iteratedDeriv n (cgf (NovaesStrongAbsorption.wignerDelay M γ)
    (NovaesStrongAbsorption.law M γ)) 0

/-- Novaes, arXiv:2305.18235v1, Eq. (58). The constants may depend on M and n. -/
def wishpool_target_prop : Prop :=
  ∀ M : ℕ, 1 ≤ M → ∀ n : ℕ, 2 ≤ n → ∃ C γ₀ : ℝ, 0 < γ₀ ∧ ∀ γ : ℝ, γ₀ ≤ γ →
    |(-1 : ℝ) ^ n * NovaesStrongAbsorption.cumulant M n γ -
      ((n - 1).factorial / ((M : ℝ) ^ (2 * n - 2) * γ ^ (2 * n)) -
        (2 * n - 1) * n * (n - 1).factorial / ((M : ℝ) ^ (2 * n - 2) * γ ^ (2 * n + 1)))| ≤
      C / γ ^ (2 * n + 2)

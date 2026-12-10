import Mathlib

open scoped BigOperators

noncomputable def GohGlibichukKonyagin.pushforward {X Y : Type*} [Fintype X]
    (f : X → Y) (μ : X → ℝ) (y : Y) : ℝ :=
  by classical exact ∑ x, if f x = y then μ x else 0

noncomputable def GohGlibichukKonyagin.sumLaw {p : ℕ} [Fact p.Prime]
    (n : ℕ) (μ : ZMod p → ℝ) (z : ZMod p) : ℝ :=
  GohGlibichukKonyagin.pushforward
    (fun v : (Fin n → ZMod p) × (Fin n → ZMod p) => ∑ i, v.1 i * v.2 i)
    (fun v => ∏ i, μ (v.1 i) * μ (v.2 i)) z

noncomputable def GohGlibichukKonyagin.Hbits {p : ℕ} [Fact p.Prime]
    (μ : ZMod p → ℝ) : ℝ :=
  (∑ a, Real.negMulLog (μ a)) / Real.log 2

def wishpool_target_prop : Prop :=
  ∃ k : ℕ, 3 ≤ k ∧ ∀ (p : ℕ) (_hp : p.Prime),
    letI : Fact p.Prime := ⟨_hp⟩
    ∀ μ : ZMod p → ℝ, (∀ a, 0 ≤ μ a) → (∑ a, μ a) = 1 →
      min (2 * GohGlibichukKonyagin.Hbits μ) (Real.logb 2 p) - 1 ≤
        GohGlibichukKonyagin.Hbits (GohGlibichukKonyagin.sumLaw k μ)

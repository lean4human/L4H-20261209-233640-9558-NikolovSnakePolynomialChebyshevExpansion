-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Analytic.Chebyshev.SnakeChebyshevExpansionRefutation

open Polynomial

/-- Transfer the upstream negation to the conjecture with the source's admissibility premise. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Analytic.Chebyshev.SnakeChebyshevExpansionRefutation.result
  intro μ hcont hnonneg heven hconv n ω hsnake
  change nikolovIsSnake μ n ω at hsnake
  by_cases hw : ω = 0
  · subst ω
    refine ⟨fun _ => 0, fun _ => le_rfl, ?_⟩
    simp
  · exact h μ hcont hnonneg heven hconv n ⟨ω, hw, hsnake.1, hsnake.2.1⟩ ω hsnake

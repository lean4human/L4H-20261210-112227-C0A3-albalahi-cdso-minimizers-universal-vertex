import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Analysis.SpecialFunctions.Sqrt

open SimpleGraph
open scoped BigOperators

noncomputable def cdsoIndex {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ℝ :=
  ∑ e ∈ G.edgeFinset, Sym2.lift ⟨
    (fun u v => Real.sqrt ((G.degree u : ℝ)^2 + (G.degree v : ℝ)^2) /
      max (G.degree u : ℝ) (G.degree v : ℝ)),
    (fun u v => by dsimp; rw [add_comm, max_comm])⟩ e

noncomputable def cdsoCyclomaticNumber {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ℕ := by
  classical
  exact sInf {k : ℕ | ∃ s : Finset (Sym2 (Fin n)),
    s ⊆ G.edgeFinset ∧ s.card = k ∧ (G.deleteEdges s).IsAcyclic}

def wishpool_target_prop : Prop :=
  ∀ (n ℓ : ℕ), 1 ≤ ℓ → ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    G.Connected → cdsoCyclomaticNumber G = ℓ →
    (∀ (H : SimpleGraph (Fin n)) [DecidableRel H.Adj],
      H.Connected → cdsoCyclomaticNumber H = ℓ → cdsoIndex G ≤ cdsoIndex H) →
    ∃ v : Fin n, ∀ w : Fin n, w ≠ v → G.Adj v w

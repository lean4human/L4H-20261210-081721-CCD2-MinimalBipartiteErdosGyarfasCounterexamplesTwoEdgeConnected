import Mathlib

-- The definitions follow TrureTuring at 1161e97e2525bf5f234321685d4420c8c52f30a4.
open SimpleGraph

private def HasPowTwoCycle {V : Type} (G : SimpleGraph V) : Prop :=
  ∃ v, ∃ c : G.Walk v v, c.IsCycle ∧ ∃ k : ℕ, 2 ≤ k ∧ c.length = 2 ^ k

/-- A nonempty finite bipartite graph of minimum degree at least three with no
cycle whose length is a power of two. -/
private def IsBipCounterexample {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  Nonempty V ∧ G.Colorable 2 ∧ (∀ v, 3 ≤ G.degree v) ∧ ¬ HasPowTwoCycle G

/-- Minimality in the lexicographic order of the vertex and edge counts,
among counterexamples on all finite vertex types. -/
private def IsMinimalBipCounterexample {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  IsBipCounterexample G ∧
    ∀ (W : Type) [Fintype W] [DecidableEq W] (H : SimpleGraph W)
      [DecidableRel H.Adj], IsBipCounterexample H →
        (Fintype.card V < Fintype.card W ∨
          (Fintype.card V = Fintype.card W ∧ G.edgeFinset.card ≤ H.edgeFinset.card))

/-- The bipartite two-edge-connectivity assertion. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj], IsMinimalBipCounterexample G →
      G.Connected ∧ ∀ e ∈ G.edgeSet, (G.deleteEdges {e}).Connected

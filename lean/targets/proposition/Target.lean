import Mathlib

universe u v

/-- A simple three-uniform hypergraph with a specified vertex type. -/
structure E593TripleSystem (V : Type u) where
  edges : Set (Set V)
  edge_size : ∀ e ∈ edges, e.ncard = 3

/-- A proper coloring has no monochromatic triple. -/
def E593Colorable {V : Type u} (H : E593TripleSystem V) (C : Type v) : Prop :=
  ∃ color : V → C, ∀ e ∈ H.edges, ¬ ∃ c : C, ∀ x ∈ e, color x = c

/-- The cardinal is an attained minimum among palettes. -/
def E593HasChromaticCardinal {V : Type u}
    (H : E593TripleSystem V) (κ : Cardinal.{u}) : Prop :=
  (∃ C : Type u, Cardinal.mk C = κ ∧ E593Colorable H C) ∧
    ∀ C : Type u, E593Colorable H C → κ ≤ Cardinal.mk C

/-- The given list of triples occurs on distinct labeled vertices. -/
def E593ContainsTriples {V : Type u} {n : ℕ}
    (H : E593TripleSystem V) (triples : Set (Set (Fin n))) : Prop :=
  ∃ f : Fin n ↪ V, ∀ e ∈ triples, Set.image (fun i => f i) e ∈ H.edges

def wishpool_target_prop : Prop :=
  ∀ κ : Cardinal.{u}, Cardinal.aleph0 ≤ κ →
    ∃ (V : Type u) (H : E593TripleSystem V),
      E593HasChromaticCardinal H (Order.succ κ) ∧
      Cardinal.mk (↥H.edges) = (2 : Cardinal.{u}) ^ κ ∧
      ¬ E593ContainsTriples H ({{0, 1, 3}, {1, 2, 4}, {2, 0, 5}} : Set (Set (Fin 6))) ∧
      ¬ E593ContainsTriples H ({{0, 1, 2}, {0, 1, 3}, {0, 2, 3}} : Set (Set (Fin 4))) ∧
      ¬ E593ContainsTriples H ({{0, 1, 2}, {0, 2, 3}, {0, 3, 4}} : Set (Set (Fin 5))) ∧
      ¬ E593ContainsTriples H ({{0, 1, 2}, {0, 1, 3}, {0, 1, 4}, {2, 3, 4}} : Set (Set (Fin 5))) ∧
      ¬ E593ContainsTriples H ({{0, 1, 5}, {1, 2, 6}, {2, 3, 7}, {3, 4, 8}, {4, 0, 9}} : Set (Set (Fin 10)))

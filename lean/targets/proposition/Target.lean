import Mathlib

/-- A matroid is paving if each ground subset of size one less than its rank is independent. -/
def AliabadiZerbibQ27.IsPaving {G : Type*} (M : Matroid G) : Prop :=
  ∀ X ⊆ M.E, X.encard + 1 = M.eRank → M.Indep X

/-- A matroid is sparse paving when it and its dual are both paving. -/
def AliabadiZerbibQ27.IsSparsePaving {G : Type*} (M : Matroid G) : Prop :=
  AliabadiZerbibQ27.IsPaving M ∧ AliabadiZerbibQ27.IsPaving M✶

/-- Ordered bases are matched when their coordinatewise sums avoid the source ground set. -/
def AliabadiZerbibQ27.BasesMatched {G : Type*} [AddCommGroup G]
    (M : Matroid G) {n : ℕ} (a b : Fin n → G) : Prop :=
  ∀ i, a i + b i ∉ M.E

/-- Every ordered source basis has a matched ordered target basis. -/
def AliabadiZerbibQ27.IsMatchedTo {G : Type*} [AddCommGroup G]
    (M N : Matroid G) : Prop :=
  ∀ n : ℕ, ∀ a : Fin n → G, Function.Injective a → M.IsBase (Set.range a) →
    ∃ b : Fin n → G, Function.Injective b ∧ N.IsBase (Set.range b) ∧
      AliabadiZerbibQ27.BasesMatched M a b

/-- The universal matching assertion in Aliabadi and Zerbib's Question 2.7. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [AddCommGroup G] [IsAddTorsionFree G] (M N : Matroid G),
    M.Finite → N.Finite → M.Loopless → N.Loopless →
    0 < M.eRank → M.eRank = N.eRank → AliabadiZerbibQ27.IsSparsePaving N →
    (M.E.ncard + 1 = N.E.ncard ∨ M.E.ncard = N.E.ncard) →
    (0 : G) ∉ N.E → AliabadiZerbibQ27.IsMatchedTo M N

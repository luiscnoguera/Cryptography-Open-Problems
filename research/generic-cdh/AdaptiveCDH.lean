import GenericCDH

/-! The adaptive replay and finite averaging part of the generic-CDH bound.
This file uses a comparison tree, not a concrete elliptic-curve implementation. -/

open Finset
namespace GenericCDH

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- Once the external coins are fixed, branches can depend on tests of equality
of two obtainable expressions. Leaves represent outputs, not discrete logs. -/
inductive Decisions (F : Type*) where
  | finish (f : Aff F)
  | test (f g : Aff F) (yes no : Decisions F)

/-- Compare formal triples, rather than their evaluations. -/
def Decisions.symbolic : Decisions F → Aff F
  | .finish f => f
  | .test f g yes no => if f = g then yes.symbolic else no.symbolic

def Decisions.evaluate (x : F × F) : Decisions F → Aff F
  | .finish f => f
  | .test f g yes no => if f.eval x = g.eval x then yes.evaluate x else no.evaluate x

/-- Only distinct pairs tested along the symbolic branch need to be counted. -/
def Decisions.pairs : Decisions F → Finset (Aff F × Aff F)
  | .finish _ => ∅
  | .test f g yes no => if f = g then yes.pairs else insert (f,g) no.pairs

omit [Field F] [Fintype F] in
theorem distinct_of_mem (t : Decisions F) (ij : Aff F × Aff F) (h : ij ∈ t.pairs) :
    ij.1 ≠ ij.2 := by
  induction t with
  | finish => simp [Decisions.pairs] at h
  | test f g yes no hy hn =>
    by_cases he : f = g
    · exact hy (by simpa [Decisions.pairs, he] using h)
    · simp [Decisions.pairs, he] at h
      rcases h with rfl | h
      · exact he
      · exact hn h

omit [Fintype F] in
/-- An adaptive execution cannot first diverge without a symbolic-path collision. -/
theorem replay_agrees (t : Decisions F) (x : F × F)
    (h : ∀ ij ∈ t.pairs, ij.1.eval x ≠ ij.2.eval x) :
    t.evaluate x = t.symbolic := by
  induction t with
  | finish f => rfl
  | test f g yes no hy hn =>
    by_cases he : f = g
    · subst g
      simpa [Decisions.evaluate, Decisions.symbolic] using hy
        (by simpa [Decisions.pairs] using h)
    · have hd : f.eval x ≠ g.eval x :=
        h (f,g) (by simp [Decisions.pairs, he])
      simpa [Decisions.evaluate, Decisions.symbolic, he, hd] using hn
        (fun ij hi => h ij (by simp [Decisions.pairs, he, hi]))

def Decisions.wins (t : Decisions F) : Finset (F × F) :=
  univ.filter fun x => (t.evaluate x).eval x = x.1 * x.2

/-- Do not condition the input distribution on no collisions. Count every win
in a union of exceptional collision inputs and symbolic output wins. -/
theorem adaptive_bound (t : Decisions F) :
    t.wins.card ≤ t.pairs.card * Fintype.card F + (2 * Fintype.card F - 1) := by
  classical
  let coll := t.pairs.biUnion fun ij =>
    univ.filter fun x => ij.1.eval x = ij.2.eval x
  let guess := univ.filter fun x : F × F => t.symbolic.eval x = x.1 * x.2
  have hsub : t.wins ⊆ coll ∪ guess := by
    intro x hx
    by_cases hc : x ∈ coll
    · exact mem_union_left _ hc
    · have hs := replay_agrees t x (by
        intro ij hi he
        exact hc (mem_biUnion.mpr ⟨ij, hi, mem_filter.mpr ⟨mem_univ _, he⟩⟩))
      have hw := (mem_filter.mp hx).2
      change (t.evaluate x).eval x = x.1 * x.2 at hw
      rw [hs] at hw
      exact mem_union_right _ (mem_filter.mpr ⟨mem_univ _, hw⟩)
  have hcoll : coll.card ≤ t.pairs.card * Fintype.card F := by
    refine le_trans card_biUnion_le ?_
    calc
      _ ≤ ∑ ij ∈ t.pairs, Fintype.card F :=
        sum_le_sum fun ij hi => collision_bound _ _ (distinct_of_mem t ij hi)
      _ = _ := by simp
  exact (card_le_card hsub).trans
    ((card_union_le _ _).trans (Nat.add_le_add hcoll (mixed_bound t.symbolic)))

/-- A bound uniform over the seed also bounds the aggregate success count
for product sampling of seeds and inputs. No branch is assumed nonadaptive. -/
theorem aggregate_bound {S : Type*} [Fintype S] (strategy : S → Decisions F)
    (B : Nat) (h : ∀ s, (strategy s).pairs.card ≤ B) :
    (∑ s, (strategy s).wins.card) ≤
      Fintype.card S * (B * Fintype.card F + (2 * Fintype.card F - 1)) := by
  classical
  calc
    _ ≤ ∑ _ : S, (B * Fintype.card F + (2 * Fintype.card F - 1)) :=
      sum_le_sum fun s _ => (adaptive_bound _).trans
        (Nat.add_le_add_right (Nat.mul_le_mul_right _ (h s)) _)
    _ = _ := by simp

end GenericCDH

#print axioms GenericCDH.replay_agrees
#print axioms GenericCDH.adaptive_bound
#print axioms GenericCDH.aggregate_bound

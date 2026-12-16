import GenericCDH
import Mathlib.Data.Finset.Powerset

open Finset
namespace GenericCDH

def orderedPairs (m : Nat) : Finset (Fin m × Fin m) :=
  univ.filter fun ij => ij.1 < ij.2

/-- Index each unordered comparison by its two-element subset. -/
theorem orderedPairs_card_le (m : Nat) : (orderedPairs m).card ≤ m.choose 2 := by
  classical
  let target := (univ : Finset (Fin m)).powersetCard 2
  have h : (orderedPairs m).card ≤ target.card := by
    apply card_le_card_of_injOn (fun ij : Fin m × Fin m => {ij.1, ij.2})
    · intro ij hij
      have hlt : ij.1 < ij.2 := (mem_filter.mp hij).2
      simp [target, mem_powersetCard, hlt.ne]
    · rintro ⟨i,j⟩ hij ⟨a,b⟩ hab he
      change ({i,j} : Finset (Fin m)) = {a,b} at he
      have hij' : i < j := (mem_filter.mp hij).2
      have hab' : a < b := (mem_filter.mp hab).2
      have hi : i = a ∨ i = b := by
        have h : i ∈ ({a,b} : Finset (Fin m)) := by rw [← he]; simp
        simpa using h
      have hj : j = a ∨ j = b := by
        have h : j ∈ ({a,b} : Finset (Fin m)) := by rw [← he]; simp
        simpa using h
      rcases hi with rfl | rfl <;> rcases hj with rfl | rfl
      · exact (lt_irrefl _ hij').elim
      · rfl
      · exact (lt_asymm hij' hab').elim
      · exact (lt_irrefl _ hij').elim
  simpa [target, card_powersetCard] using h

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- With q operation results and three starting handles, repeated formal
expressions need no collision event of their own. -/
def queryComparisons (q : Nat) (trace : Fin (q + 3) → Aff F) :
    Finset (Fin (q + 3) × Fin (q + 3)) :=
  (orderedPairs (q + 3)).filter fun ij => trace ij.1 ≠ trace ij.2

theorem query_budget (q : Nat) (trace : Fin (q + 3) → Aff F) (out : Aff F) :
    (((queryComparisons q trace).biUnion fun ij =>
       univ.filter fun x => (trace ij.1).eval x = (trace ij.2).eval x) ∪
       (univ.filter fun x => out.eval x = x.1 * x.2)).card ≤
      (q + 3).choose 2 * Fintype.card F + (2 * Fintype.card F - 1) := by
  refine (transcript_bound trace (queryComparisons q trace)
    (fun ij h => (mem_filter.mp h).2) out).trans ?_
  exact Nat.add_le_add_right (Nat.mul_le_mul_right _
    ((card_le_card (filter_subset _ _)).trans (orderedPairs_card_le _))) _

end GenericCDH

#print axioms GenericCDH.query_budget

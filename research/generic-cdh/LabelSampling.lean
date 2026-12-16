import Mathlib.Data.Fintype.Perm
import Mathlib.SetTheory.Cardinal.Finite

/-! Deferred sampling: unused output labels have equipotent extension fibers
under a uniform random permutation. This is a finite counting statement. -/

namespace GenericCDH

variable {L : Type*} [DecidableEq L]

def Prescribed (seen : Finset L) (observed : L → L) (x y : L) :=
  {e : Equiv.Perm L // (∀ i ∈ seen, e i = observed i) ∧ e x = y}

/-- Swapping two unused labels bijects the possible encodings giving either
answer. This fixes every previous assignment, not just the set of used labels. -/
def unusedLabelEquiv (seen : Finset L) (observed : L → L) (x y z : L)
    (hy : ∀ i ∈ seen, observed i ≠ y) (hz : ∀ i ∈ seen, observed i ≠ z) :
    Prescribed seen observed x y ≃ Prescribed seen observed x z where
  toFun e :=
    ⟨e.val.trans (Equiv.swap y z), by
      constructor
      · intro i hi
        change Equiv.swap y z (e.val i) = observed i
        rw [e.property.1 i hi, Equiv.swap_apply_of_ne_of_ne (hy i hi) (hz i hi)]
      · change Equiv.swap y z (e.val x) = z
        rw [e.property.2, Equiv.swap_apply_left]⟩
  invFun e :=
    ⟨e.val.trans (Equiv.swap y z), by
      constructor
      · intro i hi
        change Equiv.swap y z (e.val i) = observed i
        rw [e.property.1 i hi, Equiv.swap_apply_of_ne_of_ne (hy i hi) (hz i hi)]
      · change Equiv.swap y z (e.val x) = y
        rw [e.property.2, Equiv.swap_apply_right]⟩
  left_inv e := by
    apply Subtype.ext
    ext i
    change Equiv.swap y z (Equiv.swap y z (e.val i)) = e.val i
    exact (Equiv.swap y z).left_inv _
  right_inv e := by
    apply Subtype.ext
    ext i
    change Equiv.swap y z (Equiv.swap y z (e.val i)) = e.val i
    exact (Equiv.swap y z).left_inv _

theorem unusedLabel_card [Fintype L] (seen : Finset L) (observed : L → L) (x y z : L)
    (hy : ∀ i ∈ seen, observed i ≠ y) (hz : ∀ i ∈ seen, observed i ≠ z) :
    Nat.card (Prescribed seen observed x y) = Nat.card (Prescribed seen observed x z) :=
  Nat.card_congr (unusedLabelEquiv seen observed x y z hy hz)

end GenericCDH

#print axioms GenericCDH.unusedLabel_card

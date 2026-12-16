import CryptoOpenProblems.SecondOrderBentCoefficients

namespace CryptoOpenProblems.SecondOrderBentWalsh

/-- Boolean finite difference in direction `a`. -/
def boolDerivative (n : Nat) (f : Cube n → Bool) (a : Cube n) : Cube n → Bool :=
  fun x => f x ^^ f (add n x a)

/-- Nonzero distinct directions are exactly the independent pairs over F₂.
The sign sum counts zeros minus ones. -/
def BooleanSecondOrderBalanced (n : Nat) (f : Cube n → Bool) : Prop :=
  ∀ a b : Cube n, a ≠ zero n → b ≠ zero n → b ≠ a →
    sum n (fun x => bitSign (boolDerivative n (boolDerivative n f a) b x)) = 0

private theorem derivative_sign (n : Nat) (f : Cube n → Bool) (a : Cube n) :
    derivative n (fun x => bitSign (f x)) a = fun x => bitSign (boolDerivative n f a x) := by
  funext x
  change bitSign (f x) * bitSign (f (add n x a)) = bitSign (f x ^^ f (add n x a))
  cases f x <;> cases f (add n x a) <;> decide

/-- CAR-13.3.18: there is no Boolean function in more than three variables
whose second derivatives in all independent directions are balanced. -/
theorem no_second_order_bent_above_three {n : Nat} (hn : 3 < n) :
    ¬ ∃ f : Cube n → Bool, BooleanSecondOrderBalanced n f := by
  rintro ⟨f,h⟩
  have hs : SecondOrderBalanced n (fun x => bitSign (f x)) := by
    constructor
    · intro x
      change bitSign (f x) * bitSign (f x) = 1
      cases f x <;> decide
    · intro a b ha hb hab
      rw [derivative_sign, derivative_sign]
      exact h a b ha hb hab
  have := second_order_balanced_dimension (by omega) hs
  omega

private def cubic (x : Cube 3) : Bool :=
  x.1 && x.2.1 && x.2.2.1

/-- The three-variable endpoint is attained by x₁ x₂ x₃. -/
theorem second_order_bent_three :
    ∃ f : Cube 3 → Bool, BooleanSecondOrderBalanced 3 f := by
  refine ⟨cubic, ?_⟩
  rintro ⟨a₁,a₂,a₃,⟨⟩⟩ ⟨b₁,b₂,b₃,⟨⟩⟩
  cases a₁ <;> cases a₂ <;> cases a₃ <;> cases b₁ <;> cases b₂ <;> cases b₃ <;>
    intro ha hb hab <;>
    first | exact (ha rfl).elim | exact (hb rfl).elim | exact (hab rfl).elim
          | clear ha hb hab; decide

#print axioms no_second_order_bent_above_three
#print axioms second_order_bent_three

end CryptoOpenProblems.SecondOrderBentWalsh

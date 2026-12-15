import Std

namespace CryptoOpenProblems.AffineDerivative

def cubicDifference (a b c x y z : Bool) : Bool :=
  Bool.xor (Bool.xor x a && Bool.xor y b && Bool.xor z c) (x && y && z)

def squareParity (w x y z : Bool) : Bool :=
  Bool.xor (Bool.xor w x) (Bool.xor y z)

/-- The mixed coefficient of xy in a translated cubic monomial is c. -/
theorem coefficient_xy (a b c : Bool) :
    squareParity
      (cubicDifference a b c false false false)
      (cubicDifference a b c true false false)
      (cubicDifference a b c false true false)
      (cubicDifference a b c true true false) = c := by
  cases a <;> cases b <;> cases c <;> decide

theorem coefficient_xz (a b c : Bool) :
    squareParity
      (cubicDifference a b c false false false)
      (cubicDifference a b c true false false)
      (cubicDifference a b c false false true)
      (cubicDifference a b c true false true) = b := by
  cases a <;> cases b <;> cases c <;> decide

theorem coefficient_yz (a b c : Bool) :
    squareParity
      (cubicDifference a b c false false false)
      (cubicDifference a b c false true false)
      (cubicDifference a b c false false true)
      (cubicDifference a b c false true true) = a := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms coefficient_xy
#print axioms coefficient_xz
#print axioms coefficient_yz

end CryptoOpenProblems.AffineDerivative

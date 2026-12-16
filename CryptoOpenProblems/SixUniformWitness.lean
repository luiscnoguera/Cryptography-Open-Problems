import Std

/-! Exact finite certificate for CAR-13.6.19. No native evaluation is used. -/
namespace CAR13619

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option warningAsError true

def witness : List Nat :=
  [0, 2, 4, 13, 0, 14, 0, 5, 0, 10, 13, 12, 4, 2, 10, 7, 0, 3, 7, 15, 8, 7, 0, 4, 7, 12, 3, 3, 14, 9, 2, 14, 0, 15, 13, 9, 3, 0, 1, 9, 1, 6, 8, 4, 3, 8, 2, 2, 12, 2, 9, 12, 7, 5, 6, 15, 15, 9, 4, 9, 0, 10, 8, 9]

def value (x : Nat) : Nat := witness.getD x 0

def diffCount (a b : Nat) : Nat :=
  ((List.range 64).filter (fun x => (value x ^^^ value (x ^^^ a)) == b)).length

def checkRow (a : Nat) : Bool :=
  (List.range 16).all (fun b => (diffCount a b == 2) || (diffCount a b == 4) || (diffCount a b == 6))

theorem size_and_output_range : witness.length = 64 ∧ witness.all (· < 16) = true := by decide

theorem row_1 : checkRow 1 = true := by decide
theorem row_2 : checkRow 2 = true := by decide
theorem row_3 : checkRow 3 = true := by decide
theorem row_4 : checkRow 4 = true := by decide
theorem row_5 : checkRow 5 = true := by decide
theorem row_6 : checkRow 6 = true := by decide
theorem row_7 : checkRow 7 = true := by decide
theorem row_8 : checkRow 8 = true := by decide
theorem row_9 : checkRow 9 = true := by decide
theorem row_10 : checkRow 10 = true := by decide
theorem row_11 : checkRow 11 = true := by decide
theorem row_12 : checkRow 12 = true := by decide
theorem row_13 : checkRow 13 = true := by decide
theorem row_14 : checkRow 14 = true := by decide
theorem row_15 : checkRow 15 = true := by decide
theorem row_16 : checkRow 16 = true := by decide
theorem row_17 : checkRow 17 = true := by decide
theorem row_18 : checkRow 18 = true := by decide
theorem row_19 : checkRow 19 = true := by decide
theorem row_20 : checkRow 20 = true := by decide
theorem row_21 : checkRow 21 = true := by decide
theorem row_22 : checkRow 22 = true := by decide
theorem row_23 : checkRow 23 = true := by decide
theorem row_24 : checkRow 24 = true := by decide
theorem row_25 : checkRow 25 = true := by decide
theorem row_26 : checkRow 26 = true := by decide
theorem row_27 : checkRow 27 = true := by decide
theorem row_28 : checkRow 28 = true := by decide
theorem row_29 : checkRow 29 = true := by decide
theorem row_30 : checkRow 30 = true := by decide
theorem row_31 : checkRow 31 = true := by decide
theorem row_32 : checkRow 32 = true := by decide
theorem row_33 : checkRow 33 = true := by decide
theorem row_34 : checkRow 34 = true := by decide
theorem row_35 : checkRow 35 = true := by decide
theorem row_36 : checkRow 36 = true := by decide
theorem row_37 : checkRow 37 = true := by decide
theorem row_38 : checkRow 38 = true := by decide
theorem row_39 : checkRow 39 = true := by decide
theorem row_40 : checkRow 40 = true := by decide
theorem row_41 : checkRow 41 = true := by decide
theorem row_42 : checkRow 42 = true := by decide
theorem row_43 : checkRow 43 = true := by decide
theorem row_44 : checkRow 44 = true := by decide
theorem row_45 : checkRow 45 = true := by decide
theorem row_46 : checkRow 46 = true := by decide
theorem row_47 : checkRow 47 = true := by decide
theorem row_48 : checkRow 48 = true := by decide
theorem row_49 : checkRow 49 = true := by decide
theorem row_50 : checkRow 50 = true := by decide
theorem row_51 : checkRow 51 = true := by decide
theorem row_52 : checkRow 52 = true := by decide
theorem row_53 : checkRow 53 = true := by decide
theorem row_54 : checkRow 54 = true := by decide
theorem row_55 : checkRow 55 = true := by decide
theorem row_56 : checkRow 56 = true := by decide
theorem row_57 : checkRow 57 = true := by decide
theorem row_58 : checkRow 58 = true := by decide
theorem row_59 : checkRow 59 = true := by decide
theorem row_60 : checkRow 60 = true := by decide
theorem row_61 : checkRow 61 = true := by decide
theorem row_62 : checkRow 62 = true := by decide
theorem row_63 : checkRow 63 = true := by decide

theorem attained : diffCount 4 0 = 6 := by decide
#print axioms attained
#print axioms row_1
#print axioms row_63

end CAR13619

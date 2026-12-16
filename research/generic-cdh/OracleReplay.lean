import GenericCDH

/-! Explicit label-dependent oracle replay for fixed candidate labels.
The probability law of the label stream is separate from this theorem. -/

namespace GenericCDH.Oracle

variable {F L : Type*} [Field F] [DecidableEq F]

abbrev History (F L : Type*) := List (Aff F × L)

def lookup (same : Aff F → Aff F → Bool) (f : Aff F) (fresh : L) :
    History F L → L
  | [] => fresh
  | row :: tail => if same f row.1 then row.2 else lookup same f fresh tail

def run (same : Aff F → Aff F → Bool) (request : List L → Aff F)
    (labels : Nat → L) : Nat → History F L → History F L
  | 0, h => h
  | n + 1, h =>
    let f := request (h.map Prod.snd)
    let l := lookup same f (labels h.length) h
    run same request labels n ((f,l) :: h)

omit [Field F] [DecidableEq F] in
theorem run_length (eq : Aff F → Aff F → Bool) (request : List L → Aff F)
    (labels : Nat → L) (n : Nat) (h : History F L) :
    (run eq request labels n h).length = h.length + n := by
  induction n generalizing h with
  | zero => simp [run]
  | succ n ih => simp only [run, ih, List.length_cons]; omega

omit [Field F] [DecidableEq F] in
theorem mem_run (eq : Aff F → Aff F → Bool) (request : List L → Aff F)
    (labels : Nat → L) (n : Nat) (h : History F L) :
    ∀ row ∈ h, row ∈ run eq request labels n h := by
  induction n generalizing h with
  | zero => simp [run]
  | succ n ih =>
    intro row hr
    unfold run
    exact ih _ _ (List.mem_cons_of_mem _ hr)

omit [Field F] [DecidableEq F] in
theorem lookup_congr (eq₁ eq₂ : Aff F → Aff F → Bool) (f : Aff F) (fresh : L)
    (h : History F L) (agree : ∀ row ∈ h, eq₁ f row.1 = eq₂ f row.1) :
    lookup eq₁ f fresh h = lookup eq₂ f fresh h := by
  induction h with
  | nil => rfl
  | cons row tail ih =>
    unfold lookup
    rw [agree row (by simp), ih (fun r hr => agree r (List.mem_cons_of_mem _ hr))]

omit [Field F] [DecidableEq F] in
/-- On the final symbolic history, agreement of all pairwise comparisons
implies identical observed labels and identical subsequent requests. -/
theorem run_agrees (sym real : Aff F → Aff F → Bool) (request : List L → Aff F)
    (labels : Nat → L) (n : Nat) (h : History F L)
    (agree : ∀ a ∈ run sym request labels n h,
             ∀ b ∈ run sym request labels n h, sym a.1 b.1 = real a.1 b.1) :
    run sym request labels n h = run real request labels n h := by
  induction n generalizing h with
  | zero => rfl
  | succ n ih =>
    let f := request (h.map Prod.snd)
    let l := lookup sym f (labels h.length) h
    let h' := (f,l) :: h
    have hsubset : ∀ row ∈ h', row ∈ run sym request labels n h' := mem_run _ _ _ _ _
    have happ : lookup sym f (labels h.length) h = lookup real f (labels h.length) h := by
      apply lookup_congr
      intro row hr
      exact agree (f,l) (hsubset _ (by simp [h'])) row
        (hsubset _ (List.mem_cons_of_mem _ hr))
    change run sym request labels n h' =
      run real request labels n ((f, lookup real f (labels h.length) h) :: h)
    rw [← happ]
    exact ih h' agree

def symbolicEq (f g : Aff F) : Bool := decide (f = g)
def realEq (x : F × F) (f g : Aff F) : Bool := decide (f.eval x = g.eval x)

/-- This also covers strategies that branch on the label values, not merely
on explicitly requested comparisons. The deterministic candidate stream
may be arbitrary, provided the same stream is used by both runs. -/
theorem run_agrees_of_no_collision (request : List L → Aff F) (labels : Nat → L)
    (n : Nat) (h : History F L) (x : F × F)
    (noCollision : ∀ a ∈ run symbolicEq request labels n h,
      ∀ b ∈ run symbolicEq request labels n h, a.1.eval x = b.1.eval x → a.1 = b.1) :
    run symbolicEq request labels n h = run (realEq x) request labels n h := by
  apply run_agrees
  intro a ha b hb
  have hiff : a.1 = b.1 ↔ a.1.eval x = b.1.eval x :=
    ⟨fun h => congrArg (fun f => f.eval x) h, noCollision a ha b hb⟩
  simp [symbolicEq, realEq, hiff]

end GenericCDH.Oracle

#print axioms GenericCDH.Oracle.run_length
#print axioms GenericCDH.Oracle.run_agrees_of_no_collision

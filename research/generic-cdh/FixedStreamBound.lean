import QueryBudget
import OracleReplay

open Finset
namespace GenericCDH.Oracle

variable {F L : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- Count successful input pairs in the lazy real run for every fixed stream.
The request function is even allowed to supply arbitrary affine forms. The
first three slots cover disclosure of the public handles. The output depends
only on the generated history. -/
theorem fixed_stream_bound (q : Nat) (request : List L → Aff F) (labels : Nat → L)
    (output : History F L → Aff F) :
    (univ.filter fun x : F × F =>
      (output (run (realEq x) request labels (q + 3) [])).eval x = x.1 * x.2).card ≤
      (q + 3).choose 2 * Fintype.card F + (2 * Fintype.card F - 1) := by
  let hist := run symbolicEq request labels (q + 3) []
  have hlen : hist.length = q + 3 := by simp [hist, run_length]
  let trace : Fin (q + 3) → Aff F := fun i => (hist.get (Fin.cast hlen.symm i)).1
  let bad := (queryComparisons q trace).biUnion fun ij =>
    univ.filter fun x => (trace ij.1).eval x = (trace ij.2).eval x
  let guess := univ.filter fun x : F × F => (output hist).eval x = x.1 * x.2
  have htrace : ∀ a ∈ hist, ∃ i, trace i = a.1 := by
    intro a ha
    obtain ⟨i, hi⟩ := List.mem_iff_get.mp ha
    refine ⟨Fin.cast hlen i, ?_⟩
    simpa [trace] using congrArg Prod.fst hi
  refine (card_le_card (t := bad ∪ guess) ?_).trans (query_budget q trace (output hist))
  intro x hx
  by_cases hb : x ∈ bad
  · exact mem_union_left _ hb
  · have hordered (i j : Fin (q + 3)) (hlt : i < j)
        (heval : (trace i).eval x = (trace j).eval x) : trace i = trace j := by
      by_contra hne
      have hi : (i,j) ∈ queryComparisons q trace := by
        simp [queryComparisons, orderedPairs, hlt, hne]
      exact hb (mem_biUnion.mpr ⟨(i,j), hi, mem_filter.mpr ⟨mem_univ _, heval⟩⟩)
    have hsafe : ∀ a ∈ hist, ∀ b ∈ hist, a.1.eval x = b.1.eval x → a.1 = b.1 := by
      intro a ha b hb he
      obtain ⟨i, hi⟩ := htrace a ha
      obtain ⟨j, hj⟩ := htrace b hb
      rw [← hi, ← hj] at he ⊢
      rcases lt_trichotomy i j with hij | rfl | hji
      · exact hordered i j hij he
      · rfl
      · exact (hordered j i hji he.symm).symm
    have hrun := run_agrees_of_no_collision request labels (q + 3) [] x hsafe
    have hw := (mem_filter.mp hx).2
    rw [← hrun] at hw
    exact mem_union_right _ (mem_filter.mpr ⟨mem_univ _, hw⟩)

/-- Any independent finite seed can choose the stream and the strategy.
Averaging preserves the same bound; the choices need not be uniform across
algorithms, since seeds may repeat an algorithm. -/
theorem seeded_stream_bound {S : Type*} [Fintype S]
    (q : Nat) (request : S → List L → Aff F) (labels : S → Nat → L)
    (output : S → History F L → Aff F) :
    (∑ s, (univ.filter fun x : F × F =>
      (output s (run (realEq x) (request s) (labels s) (q + 3) [])).eval x =
        x.1 * x.2).card) ≤
      Fintype.card S * ((q + 3).choose 2 * Fintype.card F +
        (2 * Fintype.card F - 1)) := by
  calc
    _ ≤ ∑ _ : S, ((q + 3).choose 2 * Fintype.card F + (2 * Fintype.card F - 1)) :=
      sum_le_sum fun s _ => fixed_stream_bound q _ _ _
    _ = _ := by simp

end GenericCDH.Oracle

#print axioms GenericCDH.Oracle.fixed_stream_bound
#print axioms GenericCDH.Oracle.seeded_stream_bound

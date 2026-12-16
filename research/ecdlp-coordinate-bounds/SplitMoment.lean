import TensorBitTree

open Finset
namespace TensorBitTree

private theorem finite_average_witness {Q : Type*} [Fintype Q] [Nonempty Q]
    (f : Q → ℝ) (b : ℝ) (hf : ∑ q, f q ≤ (Fintype.card Q : ℝ)*b) :
    ∃ q, f q ≤ b := by
  classical
  by_contra h
  push_neg at h
  have hlt : (∑ _ : Q,b) < ∑ q, f q :=
    sum_lt_sum_of_nonempty univ_nonempty (fun q _ => h q)
  have hh : (∑ _ : Q,b) = (Fintype.card Q : ℝ)*b := by simp
  rw [hh] at hlt
  linarith

private theorem cardinal_partition {X Q : Type*} (probe : Q → X → Bool) (q : Q)
    (S : Finset X) : (lower probe q S).card + (upper probe q S).card = S.card := by
  classical
  have hd : Disjoint (lower probe q S) (upper probe q S) := by
    apply Finset.disjoint_left.mpr
    intro x h0 h1
    have b0 := (mem_filter.mp h0).2
    have b1 := (mem_filter.mp h1).2
    rw [b0] at b1
    contradiction
  have hu : lower probe q S ∪ upper probe q S = S := by
    ext x
    simp [lower, upper, mem_union, mem_filter]
    cases probe q x <;> simp
  rw [← card_union_of_disjoint hd, hu]

private theorem fits_cap (N s t : ℕ) (hs : 5 ≤ s) (hN : s ≤ N)
    (ht : (t:ℝ) ≤ (s:ℝ)/2 + Real.sqrt s/2 + s/(2*N : ℝ)) : t ≤ cap N s := by
  have hn : (0:ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hs5 : (5:ℝ) ≤ s := by exact_mod_cast hs
  have hsn : (s:ℝ) ≤ N := by exact_mod_cast hN
  have hsqr := Real.sq_sqrt (show 0 ≤ (s:ℝ) by positivity)
  have hsqrt : Real.sqrt s ≤ (s:ℝ)-2 := by
    apply (Real.sqrt_le_left (by linarith)).2
    nlinarith
  have hb : (s:ℝ)/(2*N) ≤ 1/2 := by
    rw [div_le_iff₀ (by positivity)]
    linarith
  have hts : t < s := by
    exact_mod_cast (show (t:ℝ)<s by linarith)
  have hmul : (t:ℝ)*(2*N) ≤ ((N:ℝ)+1)*s + N*Real.sqrt s := by
    have hm := mul_le_mul_of_nonneg_right ht (show 0 ≤ (2:ℝ)*N by positivity)
    have hh : ((s:ℝ)/2 + Real.sqrt s/2 + s/(2*N : ℝ)) * (2*N) =
        ((N:ℝ)+1)*s + N*Real.sqrt s := by field_simp; ring
    exact hm.trans_eq hh
  let lhs := t*(2*N)
  let base := (N+1)*s
  have hf : lhs ≤ base+Nat.sqrt (N*N*s) := by
    by_cases h : lhs ≤ base
    · omega
    · have hsubR : (↑(lhs-base):ℝ) ≤ N*Real.sqrt s := by
        rw [Nat.cast_sub (by omega)]
        push_cast [lhs,base]
        linarith
      have hp : (↑(lhs-base):ℝ) * ↑(lhs-base) ≤ (N:ℝ)*(N:ℝ)*(s:ℝ) := by
        have hh := mul_le_mul hsubR hsubR (show 0 ≤ (↑(lhs-base):ℝ) by positivity)
          (show 0 ≤ (N:ℝ)*Real.sqrt s by positivity)
        nlinarith
      have hz : lhs-base ≤ Nat.sqrt (N*N*s) :=
        Nat.le_sqrt.mpr (by exact_mod_cast hp)
      omega
  simp only [cap, if_neg (by omega : ¬ s≤2), if_neg (by omega : ¬ s≤4)]
  exact le_min (by omega) ((Nat.le_div_iff_mul_le (by omega)).mpr hf)

/-- The universal +2 depth bound from the actual two moment inequalities.
The geometric derivation of the moments is separate. -/
theorem depth_plus_two_of_moments {X Q : Type*} [Fintype Q] [Nonempty Q]
    (probe : Q → X → Bool) (N : ℕ) (hN : 3 ≤ N) (S : Finset X) (hS : S.card ≤ N)
    (separates : ∀ x y, x ≠ y → ∃ q, probe q x ≠ probe q y)
    (four : ∀ A : Finset X, A.card = 4 →
      ∑ q, ((upper probe q A).card - (2:ℝ))^2 < Fintype.card Q)
    (moment : ∀ A : Finset X, 5 ≤ A.card → A.card ≤ N →
      ∑ q, ((upper probe q A).card - (A.card:ℝ)/2)^2 ≤
        (Fintype.card Q:ℝ)*(Real.sqrt A.card/2 + A.card/(2*N : ℝ))^2) :
    Identifies probe (Nat.clog 2 N + 2) S := by
  classical
  apply identifies_of_cap probe N (by omega) _ _ S hS
    (((descend_mono N (by omega) _ ) hS).trans (cap_certificate N hN))
  intro A ha hAn
  by_cases hsmall : A.card ≤ 3
  · have hab : ∃ x ∈ A, ∃ y ∈ A, x ≠ y := by
      by_contra hh
      push_neg at hh
      have h := Finset.card_le_one.mpr hh
      omega
    obtain ⟨x,hx,y,hy,hxy⟩ := hab
    obtain ⟨q,hq⟩ := separates x y hxy
    have hp := cardinal_partition probe q A
    have hn : 0 < (lower probe q A).card ∧ 0 < (upper probe q A).card := by
      cases hxq : probe q x <;> cases hyq : probe q y
      · exact (hq (by simp [hxq,hyq])).elim
      · exact ⟨card_pos.mpr ⟨x,mem_filter.mpr ⟨hx,hxq⟩⟩,
          card_pos.mpr ⟨y,mem_filter.mpr ⟨hy,hyq⟩⟩⟩
      · exact ⟨card_pos.mpr ⟨y,mem_filter.mpr ⟨hy,hyq⟩⟩,
          card_pos.mpr ⟨x,mem_filter.mpr ⟨hx,hxq⟩⟩⟩
      · exact (hq (by simp [hxq,hyq])).elim
    refine ⟨q, ?_, ?_⟩ <;> by_cases hh : A.card≤2 <;> simp [cap,hh,show A.card≤4 by omega] <;> omega
  by_cases hfour : A.card = 4
  · let C := (Fintype.card Q : ℝ)
    have h : ∃ q, ((upper probe q A).card-(2:ℝ))^2 < 1 := by
      by_contra hn
      push_neg at hn
      have hs : (∑ _ : Q,(1:ℝ)) ≤ ∑ q, ((upper probe q A).card-(2:ℝ))^2 :=
        sum_le_sum fun q _ => hn q
      have hz := four A hfour
      simp at hs
      linarith
    obtain ⟨q,hq⟩ := h
    have he : (upper probe q A).card = 2 := by
      have h0 : (1:ℝ) < (upper probe q A).card := by nlinarith
      have h1 : ((upper probe q A).card:ℝ) < 3 := by nlinarith
      exact Nat.le_antisymm (Nat.lt_succ_iff.mp (by exact_mod_cast h1))
        (by exact_mod_cast h0)
    have hp := cardinal_partition probe q A
    refine ⟨q, ?_, ?_⟩
    · simp [cap,hfour]; omega
    · simp [cap,hfour,he]
  have hl : 5 ≤ A.card := by omega
  let b := Real.sqrt A.card/2 + A.card/(2*N : ℝ)
  obtain ⟨q,hq⟩ := finite_average_witness _ (b^2) (moment A hl hAn)
  have hb : 0 ≤ b := by dsimp [b]; positivity
  have habs := sq_le_sq.mp hq
  rw [abs_of_nonneg hb] at habs
  obtain ⟨hlo,hhi⟩ := abs_le.mp habs
  have hU : ((upper probe q A).card:ℝ) ≤ A.card/2 + b := by linarith
  have hL : ((lower probe q A).card:ℝ) ≤ A.card/2 + b := by
    have hp : ((lower probe q A).card:ℝ) + (upper probe q A).card = A.card := by
      exact_mod_cast cardinal_partition probe q A
    linarith
  exact ⟨q, fits_cap _ _ _ hl hAn (by dsimp [b] at hL; linarith),
    fits_cap _ _ _ hl hAn (by dsimp [b] at hU; linarith)⟩
end TensorBitTree

#print axioms TensorBitTree.depth_plus_two_of_moments

import Mathlib.Data.Nat.Log
import Mathlib.Data.Nat.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-! The depth argument for binary probes with the orbit-tensor split guarantees. -/

namespace TensorBitTree

def cap (N s : ℕ) : ℕ :=
  if s ≤ 2 then 1 else if s ≤ 4 then 2 else
    min (s - 1) (((N + 1) * s + Nat.sqrt (N * N * s)) / (2 * N))

def descend (N : ℕ) : ℕ → ℕ → ℕ
  | 0, s => s
  | k + 1, s => descend N k (cap N s)

theorem cap_mono (N : ℕ) (hN : 0 < N) : Monotone (cap N) := by
  intro s t hst
  have hlarge (ht : 4 < t) : 2 ≤ min (t - 1)
      (((N + 1) * t + Nat.sqrt (N * N * t)) / (2 * N)) := by
    apply le_min (by omega)
    apply (Nat.le_div_iff_mul_le (by omega)).2
    calc
      _ ≤ N * t := by
        rw [show 2 * (2 * N) = N * 4 by ring]
        exact Nat.mul_le_mul_left _ (by omega)
      _ ≤ _ := by
        rw [Nat.add_mul, one_mul]
        omega
  unfold cap
  by_cases ht₂ : t ≤ 2
  · simp [ht₂, hst.trans ht₂]
  by_cases ht₄ : t ≤ 4
  · by_cases hs₂ : s ≤ 2
    · simp [ht₂, ht₄, hs₂]
    · simp [ht₂, ht₄, hs₂, hst.trans ht₄]
  simp only [if_neg ht₂, if_neg ht₄]
  by_cases hs₂ : s ≤ 2
  · simpa [hs₂] using (Nat.le_trans (by decide : 1 ≤ 2) (hlarge (by omega)))
  by_cases hs₄ : s ≤ 4
  · simpa [hs₂, hs₄] using hlarge (by omega)
  simp only [if_neg hs₂, if_neg hs₄]
  exact min_le_min (Nat.sub_le_sub_right hst _)
    (Nat.div_le_div_right (Nat.add_le_add (Nat.mul_le_mul_left _ hst)
      (Nat.sqrt_le_sqrt (Nat.mul_le_mul_left _ hst))))

theorem descend_mono (N : ℕ) (hN : 0 < N) (k : ℕ) :
    Monotone (descend N k) := by
  induction k with
  | zero => exact monotone_id
  | succ k ih => exact ih.comp (cap_mono N hN)

theorem descend_add (N u v s : ℕ) :
    descend N (u + v) s = descend N v (descend N u s) := by
  induction u generalizing s with
  | zero => simp [descend]
  | succ u ih =>
    rw [Nat.succ_add]
    exact ih (cap N s)

theorem descend_flip (N k s : ℕ) :
    descend N (k + 1) s = cap N (descend N k s) := by
  rw [descend_add]
  rfl

/-- This finite certificate checks every size, including composite sizes
as pure arithmetic; it asserts nothing about their group actions. -/
theorem small_cap_certificate :
    ∀ N : Fin 512, 3 ≤ N.val →
      descend N.val (Nat.clog 2 N.val + 2) N.val ≤ 1 := by
  native_decide

private theorem cap_le_real (N s : ℕ) (hN : 0 < N) (hs : 4 < s) :
    (cap N s : ℝ) ≤ ((1 + 1 / (N : ℝ)) / 2) * s + Real.sqrt s / 2 := by
  simp only [cap, if_neg (by omega : ¬ s ≤ 2), if_neg (by omega : ¬ s ≤ 4)]
  apply (Nat.cast_le.mpr (min_le_right _ _)).trans
  have hd := Nat.div_mul_le_self ((N + 1) * s + Nat.sqrt (N * N * s)) (2*N)
  have hd' : (↑(((N+1)*s + Nat.sqrt (N*N*s)) / (2*N)) : ℝ) * (2*N) ≤
      (N+1)*s + ↑(Nat.sqrt (N*N*s)) := by exact_mod_cast hd
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have hsqrt : (Nat.sqrt (N*N*s) : ℝ) ≤ (N : ℝ) * Real.sqrt s := by
    have hsq : ((Nat.sqrt (N*N*s) : ℝ))^2 ≤ (N : ℝ)^2 * s := by
      rw [pow_two, pow_two]
      exact_mod_cast (Nat.sqrt_le (N*N*s))
    have hmul : 0 ≤ (N : ℝ) * Real.sqrt s := mul_nonneg hn.le (Real.sqrt_nonneg _)
    nlinarith [Real.sq_sqrt (show 0 ≤ (s : ℝ) by positivity)]
  refine le_of_mul_le_mul_right ?_ (show 0 < 2*(N:ℝ) by positivity)
  calc
    _ ≤ (N+1)*s + (N:ℝ)*Real.sqrt s := hd'.trans (add_le_add_left hsqrt _)
    _ = _ := by field_simp; ring

private theorem sqrt_cap (N s : ℕ) (hN : 512 ≤ N) (hs : 1 ≤ s) :
    Real.sqrt (cap N s) ≤
      Real.sqrt ((1 + 1/(N : ℝ))/2) * Real.sqrt s + 1/(2*Real.sqrt 2) := by
  let r := Real.sqrt ((1 + 1/(N : ℝ))/2)
  let c := (1:ℝ)/(2*Real.sqrt 2)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hc : 0 ≤ c := by dsimp [c]; positivity
  have hr2 : r^2 = (1+1/(N:ℝ))/2 := Real.sq_sqrt (by positivity)
  have hhalf : (1:ℝ)/2 ≤ r^2 := by
    rw [hr2]
    have hh : (0:ℝ) ≤ 1/(N:ℝ) := by positivity
    linarith
  have hr0 : (7:ℝ)/10 ≤ r := by nlinarith
  have hs2 : (Real.sqrt s)^2 = s := Real.sq_sqrt (by positivity)
  have hs0 := Real.sqrt_nonneg (s : ℝ)
  have hs1 : (1:ℝ) ≤ Real.sqrt s := by
    have h : (1:ℝ) ≤ s := by exact_mod_cast hs
    nlinarith
  have hc0 : (7:ℝ)/20 ≤ c := by
    have h : Real.sqrt 2 ≤ 10/7 := (Real.sqrt_le_left (by norm_num)).2 (by norm_num)
    dsimp [c]
    rw [le_div_iff₀ (by positivity)]
    linarith
  change Real.sqrt (cap N s) ≤ r * Real.sqrt s + c
  apply (Real.sqrt_le_left (by positivity)).2
  by_cases hsmall : s ≤ 2
  · rw [show cap N s = 1 by simp [cap, hsmall]]
    have h := mul_le_mul hr0 hs1 (by norm_num) hr
    push_cast at *
    nlinarith
  by_cases hsmall' : s ≤ 4
  · rw [show cap N s = 2 by simp [cap, hsmall, hsmall']]
    have hthree : (3:ℝ) ≤ s := by exact_mod_cast (show 3 ≤ s by omega)
    have hsl : (8:ℝ)/5 ≤ Real.sqrt s := by nlinarith
    have h := mul_le_mul hr0 hsl (by norm_num) hr
    push_cast at *
    nlinarith
  have hcap := cap_le_real N s (by omega) (by omega)
  have hrlo : Real.sqrt ((1:ℝ)/2) ≤ r := by
    apply Real.sqrt_le_sqrt
    have h : (0:ℝ) ≤ 1/(N:ℝ) := by positivity
    linarith
  have hrc : (1:ℝ)/2 ≤ 2*r*c := by
    dsimp [c]
    rw [show 2*r*(1/(2*Real.sqrt 2)) = r / Real.sqrt 2 by ring]
    rw [le_div_iff₀ (by positivity)]
    have hh : Real.sqrt ((1:ℝ)/2) = Real.sqrt 2 / 2 := by
      have ha := Real.sq_sqrt (show 0 ≤ (1:ℝ)/2 by norm_num)
      have hb := Real.sq_sqrt (show 0 ≤ (2:ℝ) by norm_num)
      nlinarith [Real.sqrt_nonneg ((1:ℝ)/2), Real.sqrt_nonneg 2]
    linarith
  nlinarith [mul_le_mul_of_nonneg_right hrc hs0, sq_nonneg c]

private theorem clog_linear (N : ℕ) (hN : 512 ≤ N) :
    512 * Nat.clog 2 N ≤ 10*N := by
  let h := Nat.clog 2 N
  change 512*h ≤ 10*N
  by_cases hl : h ≤ 10
  · omega
  have hp := Nat.pow_pred_clog_lt_self (b := 2) (by decide) (x := N) (by omega)
  have grow (j : ℕ) : 512*(j+10) ≤ 10*2^(j+9) := by
    induction j with
    | zero => decide
    | succ j ih =>
      rw [show j+1+9 = (j+9)+1 by omega, pow_succ]
      omega
  have hg := grow (h-10)
  rw [show h-10+10 = h by omega, show h-10+9 = h.pred by rw [Nat.pred_eq_sub_one]; omega] at hg
  exact hg.trans (Nat.mul_le_mul_left _ hp.le)

private theorem pow_growth (x : ℝ) (hx : 0 ≤ x) (k : ℕ) :
    (1+x)^k * (1-k*x) ≤ 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ]
    have h : (1+x)*(1-(↑k+1)*x) ≤ 1-↑k*x := by
      nlinarith [mul_nonneg (Nat.cast_nonneg k : (0:ℝ) ≤ k) (sq_nonneg x)]
    push_cast
    calc
      _ = (1+x)^k * ((1+x)*(1-(↑k+1)*x)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left h (by positivity)
      _ ≤ _ := ih

theorem large_cap_certificate (N : ℕ) (hN : 512 ≤ N) :
    descend N (Nat.clog 2 N + 2) N ≤ 1 := by
  let r := Real.sqrt ((1+1/(N:ℝ))/2)
  let c := (1:ℝ)/(2*Real.sqrt 2)
  have hn : (512:ℝ) ≤ N := by exact_mod_cast hN
  have hn0 : (0:ℝ) < N := by linarith
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r^2 = (1+1/(N:ℝ))/2 := Real.sq_sqrt (by positivity)
  have hrhi : r ≤ 71/100 := by
    have hinv : (1:ℝ)/(N:ℝ) ≤ 1/512 := by
      rw [div_le_iff₀ hn0]
      linarith
    nlinarith
  have hchi : c ≤ 71/200 := by
    have h : (100:ℝ)/71 ≤ Real.sqrt 2 := by
      nlinarith [Real.sqrt_nonneg 2, Real.sq_sqrt (show 0 ≤ (2:ℝ) by norm_num)]
    dsimp [c]
    rw [div_le_iff₀ (by positivity)]
    linarith
  have hM : r*(71/58) + c ≤ 71/58 := by linarith
  have hpos (j : ℕ) : 1 ≤ descend N j N := by
    have hd : descend N j 1 = 1 := by
      induction j with
      | zero => rfl
      | succ j ih => rw [descend_flip, ih]; simp [cap]
    rw [← hd]
    exact (descend_mono N (by omega) j) (by omega)
  have hdec (j : ℕ) : Real.sqrt (descend N j N) ≤ r^j * Real.sqrt N + 71/58 := by
    induction j with
    | zero => norm_num [descend]
    | succ j ih =>
      rw [descend_flip]
      calc
        _ ≤ r * Real.sqrt (descend N j N) + c := sqrt_cap N _ hN (hpos j)
        _ ≤ r * (r^j * Real.sqrt N + 71/58) + c :=
          add_le_add_right (mul_le_mul_of_nonneg_left ih hr) _
        _ ≤ _ := by rw [pow_succ]; linarith
  let k := Nat.clog 2 N
  have hkN : (512:ℝ)*k ≤ 10*N := by exact_mod_cast (clog_linear N hN)
  have hrat : (k:ℝ)*(1/N) ≤ 5/256 := by
    rw [mul_one_div, div_le_iff₀ hn0]
    linarith
  have hpow : (1 + 1/(N:ℝ))^k ≤ (100/99:ℝ)^2 := by
    have hg := pow_growth (1/(N:ℝ)) (by positivity) k
    have hlo : (0:ℝ) ≤ (1+1/(N:ℝ))^k := by positivity
    have hh := mul_le_mul_of_nonneg_left
      (show (251:ℝ)/256 ≤ 1-(k:ℝ)*(1/N) by linarith) hlo
    linarith
  have hsize : (N:ℝ) ≤ (2:ℝ)^k := by exact_mod_cast (Nat.le_pow_clog (b := 2) (by decide) N)
  have hpoweq : r^(2*k) * (2:ℝ)^k = (1 + 1/(N:ℝ))^k := by
    rw [pow_mul, ← mul_pow, hr2]
    ring
  have hbound : r^k * Real.sqrt N ≤ (100:ℝ)/99 := by
    have hsq : (r^k * Real.sqrt N)^2 = r^(2*k) * N := by
      rw [mul_pow, Real.sq_sqrt (by positivity), ← pow_mul, Nat.mul_comm k 2]
    have hle := mul_le_mul_of_nonneg_left hsize (show 0 ≤ r^(2*k) by positivity)
    rw [hpoweq, ← hsq] at hle
    nlinarith [hle.trans hpow, show 0 ≤ r^k * Real.sqrt N by positivity]
  have hrad := (hdec k).trans (add_le_add_right hbound (71/58:ℝ))
  have hs : descend N k N ≤ 4 := by
    have hsq := Real.sq_sqrt (show (0:ℝ) ≤ (descend N k N : ℝ) by positivity)
    have hsmall : (descend N k N : ℝ) < 5 := by
      nlinarith [Real.sqrt_nonneg (descend N k N : ℝ)]
    have hn5 : descend N k N < 5 := by exact_mod_cast hsmall
    omega
  rw [descend_add]
  have hc4 : descend N 2 4 = 1 := by simp [descend, cap]
  exact ((descend_mono N (by omega) 2) hs).trans hc4.le

theorem cap_certificate (N : ℕ) (hN : 3 ≤ N) :
    descend N (Nat.clog 2 N + 2) N ≤ 1 := by
  by_cases h : N < 512
  · exact small_cap_certificate ⟨N,h⟩ hN
  · exact large_cap_certificate N (by omega)

variable {X Q : Type*}

def lower (probe : Q → X → Bool) (q : Q) (S : Finset X) : Finset X :=
  S.filter fun x => probe q x = false

def upper (probe : Q → X → Bool) (q : Q) (S : Finset X) : Finset X :=
  S.filter fun x => probe q x = true

def Identifies (probe : Q → X → Bool) : ℕ → Finset X → Prop
  | 0, S => S.card ≤ 1
  | k+1, S => S.card ≤ 1 ∨ ∃ q,
    Identifies probe k (lower probe q S) ∧ Identifies probe k (upper probe q S)

/-- From one-step splitting to the existence of a full binary decision tree. -/
theorem identifies_of_cap (probe : Q → X → Bool) (N : ℕ) (hN : 0 < N)
    (hprobe : ∀ S : Finset X, 1 < S.card → S.card ≤ N →
      ∃ q, (lower probe q S).card ≤ cap N S.card ∧
        (upper probe q S).card ≤ cap N S.card)
    (k : ℕ) (S : Finset X) (hS : S.card ≤ N)
    (hk : descend N k S.card ≤ 1) : Identifies probe k S := by
  induction k generalizing S with
  | zero => exact hk
  | succ k ih =>
    by_cases h : S.card ≤ 1
    · exact Or.inl h
    · obtain ⟨q, hq₀, hq₁⟩ := hprobe S (by omega) hS
      refine Or.inr ⟨q, ih _ ?_ ?_, ih _ ?_ ?_⟩
      · exact (Finset.card_le_card (Finset.filter_subset _ _)).trans hS
      · exact ((descend_mono N hN k) hq₀).trans hk
      · exact (Finset.card_le_card (Finset.filter_subset _ _)).trans hS
      · exact ((descend_mono N hN k) hq₁).trans hk

end TensorBitTree

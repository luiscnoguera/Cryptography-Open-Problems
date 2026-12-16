import SplitMoment

open Finset
namespace TensorBitTree

variable {X Q : Type*} [Fintype Q] [Nonempty Q]

noncomputable def signal (probe : Q → X → Bool) (q : Q) (x : X) : ℝ :=
  if probe q x = true then 1/2 else -(1/2)

/-- Unnormalized covariance around the midpoint, not around the actual mean. -/
def HasOrbitTensor (probe : Q → X → Bool) (N : ℕ) : Prop := by
  classical
  exact ∀ x y, ∑ q, signal probe q x * signal probe q y =
    if x = y then (Fintype.card Q : ℝ)/4 else -(Fintype.card Q : ℝ)/(4*N)

omit [Fintype Q] [Nonempty Q] in
private theorem sum_signal (probe : Q → X → Bool) (q : Q) (A : Finset X) :
    ∑ x ∈ A, signal probe q x = (upper probe q A).card - (A.card:ℝ)/2 := by
  have h (x : X) : signal probe q x = (if probe q x = true then (1:ℝ) else 0) - 1/2 := by
    unfold signal
    split <;> norm_num
  simp_rw [h, sum_sub_distrib, ← sum_filter]
  simp [upper, div_eq_mul_inv, nsmul_eq_mul]

omit [Nonempty Q] in
private theorem contract (probe : Q → X → Bool) (N : ℕ) (hN : 0 < N)
    (hh : HasOrbitTensor probe N) (A : Finset X) :
    ∑ q, ((upper probe q A).card-(A.card:ℝ)/2)^2 =
      (Fintype.card Q:ℝ)*A.card*((N:ℝ)+1-A.card)/(4*N) := by
  classical
  unfold HasOrbitTensor at hh
  let K : ℝ := Fintype.card Q
  have hrow (x : X) (hx : x ∈ A) :
      (∑ y ∈ A, if x = y then K/4 else -K/(4*N)) =
      K*((N:ℝ)+1-A.card)/(4*N) := by
    have h (y : X) : (if x=y then K/4 else -K/(4*N)) =
        -K/(4*N) + (if x=y then K/4+K/(4*N) else 0) := by
      split <;> ring
    simp_rw [h, sum_add_distrib]
    rw [sum_ite_eq, if_pos hx]
    simp only [sum_const, nsmul_eq_mul]
    have hn : (N:ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hN)
    field_simp
    ring
  calc
    _ = ∑ q, ∑ x ∈ A, ∑ y ∈ A, signal probe q x * signal probe q y := by
      simp_rw [← sum_signal, pow_two, sum_mul_sum]
    _ = ∑ x ∈ A, ∑ y ∈ A, ∑ q, signal probe q x * signal probe q y := by
      rw [sum_comm]
      apply sum_congr rfl
      intro x hx
      rw [sum_comm]
    _ = ∑ _x ∈ A, K*((N:ℝ)+1-A.card)/(4*N) := by
      apply sum_congr rfl
      intro x hx
      simp_rw [hh]
      exact hrow x hx
    _ = _ := by simp [K, nsmul_eq_mul]; ring

/-- The exact depth guarantee from the finite correlation tensor.
The concrete elliptic-curve orbit identity instantiating it is documented
separately. -/
theorem depth_plus_two_of_orbitTensor (probe : Q → X → Bool) (N : ℕ) (hN : 3 ≤ N)
    (hh : HasOrbitTensor probe N) (S : Finset X) (hS : S.card ≤ N)
    (separates : ∀ x y, x ≠ y → ∃ q, probe q x ≠ probe q y) :
    Identifies probe (Nat.clog 2 N + 2) S := by
  have hn : (0:ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hq : (0:ℝ) < Fintype.card Q := by exact_mod_cast Fintype.card_pos
  apply depth_plus_two_of_moments probe N hN S hS separates
  · intro A hA
    have hc := contract probe N (by omega) hh A
    rw [hA] at hc
    norm_num at hc
    rw [hc, div_lt_iff₀ (by positivity)]
    nlinarith
  · intro A h5 hAN
    rw [contract probe N (by omega) hh A]
    have hs : (1:ℝ) ≤ A.card := by exact_mod_cast (show 1 ≤ A.card by omega)
    have hbound : (Fintype.card Q:ℝ)*A.card*((N:ℝ)+1-A.card)/(4*N) ≤
        (Fintype.card Q:ℝ)*A.card/4 := by
      rw [div_le_iff₀ (by positivity)]
      have hm := mul_le_mul_of_nonneg_left
        (show (N:ℝ)+1-A.card ≤ N by linarith)
        (show 0 ≤ (Fintype.card Q:ℝ)*A.card by positivity)
      nlinarith
    apply hbound.trans
    have hr := Real.sqrt_nonneg (A.card:ℝ)
    have hsq := Real.sq_sqrt (show (0:ℝ) ≤ A.card by positivity)
    have hnn : 0 ≤ (A.card:ℝ)/(2*N) := by positivity
    have hh' : (A.card:ℝ)/4 ≤ (Real.sqrt A.card/2 + A.card/(2*N : ℝ))^2 := by nlinarith
    have hmul := mul_le_mul_of_nonneg_left hh' hq.le
    linarith

end TensorBitTree

#print axioms TensorBitTree.depth_plus_two_of_orbitTensor

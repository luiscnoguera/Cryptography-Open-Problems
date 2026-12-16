import OrbitContraction

open Finset
namespace TensorBitTree

variable {X Q : Type*} [Fintype X] [Fintype Q]

/-- The orbit calculation uses only row balance and the transport of
ordered pairs by permutations of the space of tests. -/
theorem orbitTensor_of_symmetry (probe : Q → X → Bool) (N : ℕ)
    (hN : 3 ≤ N) (hX : Fintype.card X = N) (bias : ℝ) (hbias : bias^2 = 1/4)
    (balance : ∀ q, ∑ x, signal probe q x = bias)
    (single : ∀ x y, ∃ e : Q ≃ Q, ∀ q, probe (e q) x = probe q y)
    (pairs : ∀ x y u v, x ≠ y → u ≠ v →
      ∃ e : Q ≃ Q, ∀ q, probe (e q) x = probe q u ∧ probe (e q) y = probe q v) :
    HasOrbitTensor probe N := by
  classical
  let K : ℝ := Fintype.card Q
  let mean (x : X) := ∑ q, signal probe q x
  let cov (x y : X) := ∑ q, signal probe q x * signal probe q y
  have hn : (N : ℝ) > 0 := by exact_mod_cast (show 0 < N by omega)
  have hmean (x y : X) : mean x = mean y := by
    obtain ⟨e,he⟩ := single x y
    calc
      mean x = ∑ q, signal probe (e q) x := (Equiv.sum_comp e _).symm
      _ = mean y := sum_congr rfl fun q _ => by simp [signal,he q]
  have hm (x : X) : (N:ℝ)*mean x = K*bias := by
    calc
      (N:ℝ)*mean x = ∑ z : X, mean z := by
        simp_rw [hmean _ x]
        simp [hX]
      _ = ∑ q, ∑ z : X, signal probe q z := sum_comm
      _ = K*bias := by simp [balance,K]
  have hd (x : X) : cov x x = K/4 := by
    have h (q : Q) : signal probe q x * signal probe q x = (1:ℝ)/4 := by
      unfold signal
      split <;> norm_num
    simp [cov,h,K]
    ring
  have hpair (x y u v : X) (hxy : x ≠ y) (huv : u ≠ v) : cov x y = cov u v := by
    obtain ⟨e,he⟩ := pairs x y u v hxy huv
    calc
      cov x y = ∑ q, signal probe (e q) x * signal probe (e q) y :=
        (Equiv.sum_comp e _).symm
      _ = cov u v := sum_congr rfl fun q _ => by simp [signal,(he q).1,(he q).2]
  have hsum (x : X) : ∑ y, cov x y = K/(4*N) := by
    calc
      _ = ∑ q, signal probe q x * (∑ y, signal probe q y) := by
        unfold cov
        rw [sum_comm]
        simp_rw [mul_sum]
      _ = mean x*bias := by simp [balance,mean, sum_mul]
      _ = _ := by
        apply (eq_div_iff (by positivity : (4:ℝ)*N ≠ 0)).2
        calc
          _ = (N*mean x)*(4*bias) := by ring
          _ = K := by rw [hm]; nlinarith [congrArg (fun t : ℝ => K*t) hbias]
  classical
  unfold HasOrbitTensor
  intro x y
  change cov x y = _
  by_cases hxy : x=y
  · subst y
    simpa [K] using hd x
  rw [if_neg hxy]
  have hrow : K/4 + ((N:ℝ)-1)*cov x y = K/(4*N) := by
    calc
      _ = cov x x + ∑ z ∈ (univ : Finset X).erase x, cov x z := by
        rw [hd]
        have h (z : X) (hz : z ∈ (univ : Finset X).erase x) :
            cov x z = cov x y :=
          hpair x z x y (Ne.symm (ne_of_mem_erase hz)) hxy
        rw [sum_congr rfl h]
        simp [card_erase_of_mem (mem_univ x),hX, Nat.cast_sub (show 1≤N by omega)]
      _ = ∑ z, cov x z := by
        rw [add_comm]; exact sum_erase_add univ (cov x) (mem_univ x)
      _ = _ := hsum x
  change cov x y = -K/(4*N)
  have hN1 : (N:ℝ)-1 ≠ 0 := by
    have : (3:ℝ) ≤ N := by exact_mod_cast hN
    linarith
  apply (mul_left_cancel₀ hN1)
  calc
    _ = K/(4*N) - K/4 := by linarith
    _ = _ := by field_simp; ring

end TensorBitTree

#print axioms TensorBitTree.orbitTensor_of_symmetry

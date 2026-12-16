import OrbitSymmetry
import Mathlib.Algebra.Field.ZMod

open Finset
namespace TensorBitTree

abbrev Affine (K : Type*) [Zero K] := {a : K // a ≠ 0} × K

def evaluate {K : Type*} [Field K] (q : Affine K) (x : K) : K := q.1.1*x+q.2

def unaryProbe {K : Type*} [Field K] (b : K → Bool) (q : Affine K) (x : K) : Bool :=
  b (evaluate q x)

private def reindex {K : Type*} [Field K] (a b : K) (ha : a ≠ 0) :
    Affine K ≃ Affine K where
  toFun q := (⟨q.1.1*a,mul_ne_zero q.1.2 ha⟩,q.1.1*b+q.2)
  invFun q := (⟨q.1.1/a,div_ne_zero q.1.2 ha⟩,q.2-(q.1.1/a)*b)
  left_inv q := by
    have h : q.1.1*a/a = q.1.1 := by field_simp
    apply Prod.ext
    · exact Subtype.ext h
    · change q.1.1*b+q.2-(q.1.1*a/a)*b = q.2
      rw [h]
      ring
  right_inv q := by
    have h : q.1.1/a*a = q.1.1 := by field_simp
    apply Prod.ext
    · exact Subtype.ext h
    · change q.1.1/a*b+(q.2-q.1.1/a*b) = q.2
      ring

private theorem eval_reindex {K : Type*} [Field K] (a b : K) (ha : a ≠ 0)
    (q : Affine K) (x : K) : evaluate (reindex a b ha q) x = evaluate q (a*x+b) := by
  change q.1.1*a*x+(q.1.1*b+q.2) = q.1.1*(a*x+b)+q.2
  ring

private def affineEquiv {K : Type*} [Field K] (q : Affine K) : K ≃ K where
  toFun := evaluate q
  invFun x := (x-q.2)/q.1.1
  left_inv x := by
    unfold evaluate
    field_simp [q.1.2]
  right_inv x := by
    unfold evaluate
    field_simp [q.1.2]

private theorem input_transport {K : Type*} [Field K] (b : K → Bool)
    (x y : K) : ∃ e : Affine K ≃ Affine K, ∀ q, unaryProbe b (e q) x = unaryProbe b q y := by
  refine ⟨reindex 1 (y-x) one_ne_zero, fun q => ?_⟩
  unfold unaryProbe
  rw [eval_reindex]
  congr 2
  ring

private theorem pair_transport {K : Type*} [Field K] (b : K → Bool)
    (x y u v : K) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ e : Affine K ≃ Affine K, ∀ q,
      unaryProbe b (e q) x = unaryProbe b q u ∧ unaryProbe b (e q) y = unaryProbe b q v := by
  let a := (v-u)/(y-x)
  let t := u-a*x
  have ha : a ≠ 0 := div_ne_zero (sub_ne_zero.mpr (Ne.symm huv))
    (sub_ne_zero.mpr (Ne.symm hxy))
  have hy : a*(y-x) = v-u := (div_mul_cancel₀ _ (sub_ne_zero.mpr (Ne.symm hxy)))
  refine ⟨reindex a t ha, fun q => ?_⟩
  unfold unaryProbe
  rw [eval_reindex,eval_reindex]
  have h₀ : a*x+t = u := by dsimp [t]; ring
  have h₁ : a*y+t = v := by dsimp [t]; linear_combination hy
  rw [h₀,h₁]
  exact ⟨rfl,rfl⟩

/-- The affine-scalar query family on a prime field attains the +2 bound.
A coordinate threshold supplies the balance hypothesis in the written
elliptic-curve interpretation. -/
theorem affine_prime_depth_plus_two (N : ℕ) [Fact N.Prime] (hN : 3 ≤ N)
    (b : ZMod N → Bool)
    (hbal : ((∑ x, if b x = true then (1:ℝ)/2 else -(1/2)))^2 = 1/4) :
    Identifies (unaryProbe b) (Nat.clog 2 N + 2) (univ : Finset (ZMod N)) := by
  classical
  let bias := ∑ x, if b x = true then (1:ℝ)/2 else -(1/2)
  have hb (q : Affine (ZMod N)) : ∑ x, signal (unaryProbe b) q x = bias := by
    let v (x : ZMod N) : ℝ := if b x = true then 1/2 else -(1/2)
    change (∑ x, v ((affineEquiv q) x)) = ∑ x, v x
    exact Equiv.sum_comp (affineEquiv q) v
  have ht := orbitTensor_of_symmetry (unaryProbe b) N hN (ZMod.card N) bias hbal
    hb (input_transport b) (pair_transport b)
  haveI : Nonempty (Affine (ZMod N)) := ⟨(⟨1,one_ne_zero⟩,0)⟩
  refine depth_plus_two_of_orbitTensor _ N hN ht _ (by simp [ZMod.card]) ?_
  intro x y hxy
  by_contra hh
  push_neg at hh
  unfold HasOrbitTensor at ht
  have he (q : Affine (ZMod N)) : signal (unaryProbe b) q y = signal (unaryProbe b) q x := by
    simp [signal,hh q]
  have hx := ht x x
  have hy := ht x y
  simp only [he, if_neg hxy] at hy
  rw [if_pos rfl] at hx
  rw [hx] at hy
  have hc : (0:ℝ) < Fintype.card (Affine (ZMod N)) := by exact_mod_cast Fintype.card_pos
  have hn : (0:ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hz : -(Fintype.card (Affine (ZMod N)):ℝ)/(4*N) ≤ 0 := div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hc.le) (by positivity)
  linarith
/-- A count imbalance of one is enough: the allowed bit need only mark
one of the two integer halves. -/
theorem affine_prime_depth_plus_two_of_count (N : ℕ) [Fact N.Prime] (hN : 3 ≤ N)
    (b : ZMod N → Bool)
    (h : let c := ((univ : Finset (ZMod N)).filter fun x => b x = true).card
         2*c+1 = N ∨ 2*c = N+1) :
    Identifies (unaryProbe b) (Nat.clog 2 N + 2) (univ : Finset (ZMod N)) := by
  classical
  apply affine_prime_depth_plus_two N hN b
  let c := ((univ : Finset (ZMod N)).filter fun x => b x = true).card
  have hsum : (∑ x, if b x = true then (1:ℝ)/2 else -(1/2)) = (c:ℝ)-N/2 := by
    have hp (x : ZMod N) : (if b x=true then (1:ℝ)/2 else -(1/2)) =
        (if b x=true then (1:ℝ) else 0)-1/2 := by split <;> norm_num
    simp_rw [hp,sum_sub_distrib, ← sum_filter]
    simp [c,ZMod.card, div_eq_mul_inv,nsmul_eq_mul]
  rw [hsum]
  change 2*c+1 = N ∨ 2*c = N+1 at h
  rcases h with h|h
  · have hh : 2*(c:ℝ)+1=N := by exact_mod_cast h
    have he : (c:ℝ)-(N:ℝ)/2 = -(1/2) := by linarith
    rw [he]
    norm_num
  · have hh : 2*(c:ℝ)=(N:ℝ)+1 := by exact_mod_cast h
    have he : (c:ℝ)-(N:ℝ)/2 = 1/2 := by linarith
    rw [he]
    norm_num

end TensorBitTree

#print axioms TensorBitTree.affine_prime_depth_plus_two
#print axioms TensorBitTree.affine_prime_depth_plus_two_of_count

import Std

namespace CryptoOpenProblems.SecondOrderBentCore

private theorem pow_add_int (a : Int) (m n : Nat) : a ^ (m+n) = a^m * a^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ, Int.pow_succ, ih, Int.pow_succ, Int.mul_assoc]

private theorem twoPow_pos (n : Nat) : (0 : Int) < 2^n := Int.pow_pos (by decide)

private theorem twoPow_ne (n : Nat) : (2 : Int)^n ≠ 0 := by
  have := twoPow_pos n
  omega

private theorem twoPow_dvd_mono {m n : Nat} (h : m ≤ n) : (2 : Int)^m ∣ 2^n := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le h
  exact ⟨2^k, by rw [hk, pow_add_int]⟩

private theorem dvd_mul_both {a b c d : Int} (h : a ∣ b) (j : c ∣ d) : a*c ∣ b*d := by
  obtain ⟨x, rfl⟩ := h
  obtain ⟨y, rfl⟩ := j
  exact ⟨x*y, by ac_rfl⟩

/-- An odd factor cannot supply any factor of two. -/
theorem twoPow_dvd_mul_odd {a b : Int} (hb : b % 2 = 1) (n : Nat) :
    (2 : Int)^n ∣ a*b → (2 : Int)^n ∣ a := by
  induction n generalizing a with
  | zero => simp
  | succ n ih =>
    intro hd
    have hab : (2 : Int) ∣ a*b := Int.dvd_trans
      (twoPow_dvd_mono (m := 1) (by omega)) hd
    have ha : a % 2 = 0 := by
      have hh := (Int.dvd_iff_emod_eq_zero.mp hab)
      rw [Int.mul_emod, hb, Int.mul_one] at hh
      omega
    obtain ⟨v, hv⟩ := Int.dvd_iff_emod_eq_zero.mpr ha
    rw [hv, Int.mul_assoc, Int.pow_succ,
      Int.mul_comm ((2 : Int)^n) 2] at hd
    have hh := (Int.mul_dvd_mul_iff_left (a := (2 : Int)) (by decide)).mp hd
    have hv' := ih hh
    rw [hv, Int.pow_succ, Int.mul_comm ((2 : Int)^n) 2]
    exact (Int.mul_dvd_mul_iff_left (a := (2 : Int)) (by decide)).mpr hv'

/-- A nonzero multiple of `2^r` with odd quotient determines `r` uniquely. -/
theorem exact_twoPow_unique {r s : Nat} {x y : Int}
    (hx : x % 2 = 1) (hy : y % 2 = 1)
    (he : (2 : Int)^r * x = (2 : Int)^s * y) : r = s := by
  have hle : ∀ {a b : Nat} {u v : Int}, u % 2 = 1 →
      (2 : Int)^a * u = (2 : Int)^b * v → b ≤ a := by
    intro a b u v hu h
    by_cases hba : b ≤ a
    · exact hba
    have hl : a+1 ≤ b := by omega
    have hh : (2 : Int)^(a+1) ∣ (2 : Int)^a * u := by
      rw [h]
      exact Int.dvd_trans (twoPow_dvd_mono hl) (Int.dvd_mul_right _ _)
    rw [Int.pow_succ] at hh
    have h0 := Int.dvd_iff_emod_eq_zero.mp ((Int.mul_dvd_mul_iff_left (twoPow_ne a)).mp hh)
    omega
  exact Nat.le_antisymm (hle hy he.symm) (hle hx he)

/-- Every nonzero integer is a power of two times an odd integer. -/
theorem exists_odd_factor (a : Int) (ha : a ≠ 0) :
    ∃ r : Nat, ∃ b : Int, b % 2 = 1 ∧ a = (2 : Int)^r * b := by
  have go : ∀ m, ∀ x : Int, x.natAbs = m → x ≠ 0 →
      ∃ r : Nat, ∃ b : Int, b % 2 = 1 ∧ x = (2 : Int)^r * b := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro x hm hx
      by_cases ho : x % 2 = 1
      · exact ⟨0, x, ho, by simp⟩
      · have he : (2 : Int) ∣ x := Int.dvd_iff_emod_eq_zero.mpr (by omega)
        obtain ⟨y,hy⟩ := he
        have hy0 : y ≠ 0 := by intro h0; exact hx (by simp [hy,h0])
        have hn := Int.natAbs_pos.mpr hy0
        have hm' : m = 2*y.natAbs := by rw [← hm, hy, Int.natAbs_mul]; rfl
        obtain ⟨r,b,hb,hf⟩ := ih y.natAbs (by omega) y rfl hy0
        refine ⟨r+1,b,hb,?_⟩
        rw [hy,hf,Int.pow_succ]
        ac_rfl
  exact go a.natAbs a rfl ha

theorem square_to_twoPow (a : Int) (n : Nat) (s : Int) (hs : s % 2 = 1)
    (h : a*a = (2 : Int)^n*s) :
    ∃ r : Nat, ∃ b : Int, b % 2 = 1 ∧ n = 2*r ∧ a = (2 : Int)^r*b := by
  have ha : a ≠ 0 := by
    intro hz
    rw [hz,Int.zero_mul] at h
    have hz' : (2 : Int)^n * s = 0 := h.symm
    rcases Int.mul_eq_zero.mp hz' with hh | hh
    · exact twoPow_ne n hh
    · omega
  obtain ⟨r,b,hb,hf⟩ := exists_odd_factor a ha
  rw [hf, show ((2 : Int)^r*b)*((2 : Int)^r*b) =
    ((2 : Int)^r*(2 : Int)^r)*(b*b) by ac_rfl, ← pow_add_int] at h
  have hb' : (b*b)%2 = 1 := by rw [Int.mul_emod,hb]; decide
  have hex := exact_twoPow_unique hb' hs h
  exact ⟨r,b,hb,by omega,hf⟩

/-- The bracket in the square-coefficient identity, after extracting one factor
of two, is odd whenever the constant contribution is odd and `c ≡ 0 mod 4`. -/
private theorem bracket_normal {c u : Int} (hc : (4 : Int) ∣ c) (hu : u % 2 = 1) :
    ∃ b : Int, b % 2 = 1 ∧ 2*u+c = 2*b := by
  obtain ⟨v,hv⟩ := hc
  refine ⟨u+2*v, by omega, by omega⟩

/-- Coefficient data for the square of an integer multilinear function.
The cross term accounts for pairs of strict sub-supports. -/
structure SquareCertificate (ι : Type) (n : Nat) where
  rank : ι → Nat
  c : ι → Int
  d : ι → Int
  u : ι → Int
  cross : ι → Int
  c4 : ∀ i, 0 < rank i → (4 : Int) ∣ c i
  uOdd : ∀ i, 0 < rank i → u i % 2 = 1
  crossDvd : ∀ i, (∀ j, 0 < rank j → rank j < rank i → (2 : Int)^rank j ∣ c j) →
     (2 : Int)^(rank i+1) ∣ cross i
  square_eq : ∀ i, 0 < rank i → d i = c i * (2*u i+c i) + cross i
  dProper : ∀ i, 0 < rank i → rank i < n → (2 : Int)^(rank i+1) ∣ d i

theorem proper_coeff_dvd {ι : Type} {n : Nat} (S : SquareCertificate ι n)
    (i : ι) (hi : 0 < S.rank i) (hin : S.rank i < n) :
    (2 : Int)^S.rank i ∣ S.c i := by
  have step : ∀ r, ∀ j, S.rank j = r → 0 < r → r < n → (2 : Int)^r ∣ S.c j := by
    intro r
    induction r using Nat.strongRecOn with
    | ind r ih =>
      intro j hj hp hn
      have hpos : 0 < S.rank j := by omega
      have hl := S.crossDvd j (fun l hl hs => ih (S.rank l) (by omega) l rfl hl (by omega))
      have hd := Int.dvd_sub (S.dProper j hpos (by omega)) hl
      rw [S.square_eq j hpos, Int.add_sub_cancel] at hd
      obtain ⟨b, hb, he⟩ := bracket_normal (S.c4 j hpos) (S.uOdd j hpos)
      rw [he, ← Int.mul_assoc, Int.pow_succ] at hd
      rw [show S.c j * 2 * b = S.c j * b * 2 by ac_rfl] at hd
      have hmul := (Int.mul_dvd_mul_iff_right (a := (2 : Int)) (by decide)).mp hd
      rw [← hj]
      exact twoPow_dvd_mul_odd hb _ hmul
  exact step _ i rfl hi hin

/-- The top square coefficient determines the exact divisibility of the
top unsquared coefficient. No restriction on the dimension is imposed here. -/
theorem top_coeff_exact {ι : Type} {n : Nat} (S : SquareCertificate ι n)
    (i : ι) (hi : S.rank i = n) (hn : 0 < n) (s : Int) (hs : s % 2 = 1)
    (ht : S.d i = (2 : Int)^n * s) :
    ∃ v : Int, v % 2 = 1 ∧ S.c i = (2 : Int)^(n-1) * v := by
  have hpos : 0 < S.rank i := by omega
  have hc := S.crossDvd i (fun j hp hl => proper_coeff_dvd S j hp (by omega))
  rw [hi] at hc
  obtain ⟨z,hz⟩ := hc
  obtain ⟨b,hb,he⟩ := bracket_normal (S.c4 i hpos) (S.uOdd i hpos)
  have hsquare := S.square_eq i hpos
  rw [ht, he, hz, Int.pow_succ, ← Int.mul_assoc] at hsquare
  rw [show S.c i * 2 * b = S.c i * b * 2 by ac_rfl] at hsquare
  have hsub : (S.c i*b)*2 = (2 : Int)^n * (s-2*z) := by
    have hrew : ((2 : Int)^n * 2) * z = (2 : Int)^n * (2*z) := by ac_rfl
    rw [hrew] at hsquare
    rw [Int.mul_sub]
    omega
  have hp : (2 : Int)^n = (2 : Int)^(n-1)*2 := by
    calc
      (2 : Int)^n = (2 : Int)^((n-1)+1) := congrArg (fun r : Nat => (2 : Int)^r) (by omega)
      _ = (2 : Int)^(n-1)*2 := Int.pow_succ _ _
  have hmul : S.c i * b = (2 : Int)^(n-1) * (s-2*z) := by
    rw [hp, show ((2 : Int)^(n-1)*2)*(s-2*z) = ((2 : Int)^(n-1)*(s-2*z))*2 by ac_rfl] at hsub
    omega
  have hh : (2 : Int)^(n-1) ∣ S.c i*b := ⟨s-2*z, hmul⟩
  obtain ⟨v,hv⟩ := twoPow_dvd_mul_odd hb (n-1) hh
  rw [hv, Int.mul_assoc] at hmul
  have hprod : v*b = s-2*z := by
    exact Int.eq_of_mul_eq_mul_left (twoPow_ne _) hmul
  have hvb : (v*b)%2 = 1 := by omega
  rw [Int.mul_emod, hb, Int.mul_one] at hvb
  exact ⟨v, by omega, hv⟩

/-- The final dimension contradiction, under the two identities obtained
from Walsh squaring and inversion in the written proof. -/
theorem dimension_from_coefficients {ι : Type} {n k : Nat} (S : SquareCertificate ι n)
    (i : ι) (hi : S.rank i = n) (hk : 0 < k) (hn : n = 4*k-1)
    (s t : Int) (hs : s % 2 = 1) (ht : t % 2 = 1)
    (hd : S.d i = (2 : Int)^n * s)
    (hc : S.c i = (2 : Int)^(n-k) * t) : n = 3 := by
  obtain ⟨v,hv,hv'⟩ := top_coeff_exact S i hi (by omega) s hs hd
  have he := exact_twoPow_unique hv ht (hv'.symm.trans hc)
  omega

#print axioms proper_coeff_dvd
#print axioms top_coeff_exact
#print axioms dimension_from_coefficients

end CryptoOpenProblems.SecondOrderBentCore

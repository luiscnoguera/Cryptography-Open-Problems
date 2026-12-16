import CryptoOpenProblems.SecondOrderBentCore

namespace CryptoOpenProblems.SecondOrderBentWalsh

/-- The binary cube presented recursively so that finite sums are kernel definitions. -/
def Cube : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Cube n

def zero : (n : Nat) → Cube n
  | 0 => ()
  | n+1 => (false, zero n)

def add : (n : Nat) → Cube n → Cube n → Cube n
  | 0, _, _ => ()
  | n+1, (a,x), (b,y) => (a ^^ b, add n x y)

def bitSign : Bool → Int
  | false => 1
  | true => -1

def char : (n : Nat) → Cube n → Cube n → Int
  | 0, _, _ => 1
  | n+1, (u,v), (x,y) => bitSign (u && x) * char n v y

def sum : (n : Nat) → (Cube n → Int) → Int
  | 0, f => f ()
  | n+1, f => sum n (fun x => f (false,x)) + sum n (fun x => f (true,x))

private theorem add_cancel (n : Nat) (x a : Cube n) : add n x (add n x a) = a := by
  induction n with
  | zero => cases a; rfl
  | succ n ih =>
    obtain ⟨x,xs⟩ := x
    obtain ⟨a,as⟩ := a
    cases x <;> cases a <;> simp [add, ih]

theorem add_comm (n : Nat) (x y : Cube n) : add n x y = add n y x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨x,xs⟩ := x
    obtain ⟨y,ys⟩ := y
    cases x <;> cases y <;> simp [add, ih]

private theorem add_swap (n : Nat) (x a b : Cube n) :
    add n (add n x a) b = add n (add n x b) a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨x,xs⟩ := x
    obtain ⟨a,as⟩ := a
    obtain ⟨b,bs⟩ := b
    cases x <;> cases a <;> cases b <;> simp [add, ih]

theorem add_zero (n : Nat) (x : Cube n) : add n x (zero n) = x := by
  induction n with
  | zero => cases x; rfl
  | succ n ih =>
    obtain ⟨x,xs⟩ := x
    cases x <;> simp [add, zero, ih]

theorem char_symmetric (n : Nat) (x y : Cube n) : char n x y = char n y x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨x,xs⟩ := x
    obtain ⟨y,ys⟩ := y
    cases x <;> cases y <;> simp [char, ih]

theorem char_add (n : Nat) (v x y : Cube n) :
    char n v (add n x y) = char n v x * char n v y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨v,vs⟩ := v
    obtain ⟨x,xs⟩ := x
    obtain ⟨y,ys⟩ := y
    cases v <;> cases x <;> cases y <;> simp [char, add, bitSign, ih, Int.neg_mul, Int.mul_neg]

theorem sum_add (n : Nat) (f g : Cube n → Int) :
    sum n (fun x => f x + g x) = sum n f + sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum, ih]
    ac_rfl

theorem sum_mul_left (n : Nat) (a : Int) (f : Cube n → Int) :
    sum n (fun x => a * f x) = a * sum n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum, ih, Int.mul_add]

theorem sum_mul_right (n : Nat) (a : Int) (f : Cube n → Int) :
    sum n (fun x => f x * a) = sum n f * a := by
  simp only [Int.mul_comm _ a, sum_mul_left]

theorem sum_const (n : Nat) (t : Int) :
    sum n (fun _ => t) = (2 : Int)^n * t := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    simp only [sum, ih, Int.pow_succ]
    rw [show (2 : Int)^n * 2 * t = 2 * ((2 : Int)^n * t) by ac_rfl]
    omega

theorem sum_swap (n m : Nat) (f : Cube n → Cube m → Int) :
    sum n (fun x => sum m (f x)) = sum m (fun y => sum n (fun x => f x y)) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum, ih, sum_add]

theorem sum_translate (n : Nat) (a : Cube n) (f : Cube n → Int) :
    sum n (fun x => f (add n a x)) = sum n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨a,as⟩ := a
    cases a
    · change sum n (fun x => f (false, add n as x)) +
          sum n (fun x => f (true, add n as x)) = _
      rw [ih as (fun x => f (false,x)), ih as (fun x => f (true,x))]
      rfl
    · change sum n (fun x => f (true, add n as x)) +
          sum n (fun x => f (false, add n as x)) = _
      rw [ih as (fun x => f (false,x)), ih as (fun x => f (true,x))]
      exact Int.add_comm _ _

theorem char_zero (n : Nat) (a : Cube n) : char n (zero n) a = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨a,as⟩ := a
    simp [char, zero, bitSign, ih]

instance cubeDecEq (n : Nat) : DecidableEq (Cube n) := by
  induction n with
  | zero => unfold Cube; infer_instance
  | succ n ih => unfold Cube; infer_instance

theorem sum_char (n : Nat) (a : Cube n) :
    sum n (char n a) = if a = zero n then (2 : Int)^n else 0 := by
  induction n with
  | zero => cases a; decide
  | succ n ih =>
    obtain ⟨a,as⟩ := a
    cases a
    · change sum n (fun x => 1 * char n as x) +
          sum n (fun x => 1 * char n as x) = _
      simp only [Int.one_mul, ih]
      have he : ((false,as) : Cube (n+1)) = zero (n+1) ↔ as = zero n := by
        change (false,as) = (false,zero n) ↔ _
        simp
      simp only [he]
      split <;> simp_all only [Int.pow_succ] <;> omega
    · change sum n (fun x => 1 * char n as x) +
          sum n (fun x => (-1) * char n as x) = _
      simp only [Int.one_mul, sum_mul_left]
      have he : ((true,as) : Cube (n+1)) ≠ zero (n+1) := by
        change (true,as) ≠ (false,zero n)
        simp
      rw [if_neg he]
      change sum n (char n as) + (-1) * sum n (char n as) = 0
      omega

theorem sum_spike (n : Nat) (a : Cube n) (t : Int) :
    sum n (fun x => if x = a then t else 0) = t := by
  induction n with
  | zero => cases a; simp [sum]
  | succ n ih =>
    obtain ⟨a,as⟩ := a
    cases a
    · change sum n (fun x => if (false,x) = (false,as) then t else 0) +
          sum n (fun x => if (true,x) = (false,as) then t else 0) = t
      simp [ih, sum_const]
    · change sum n (fun x => if (false,x) = (true,as) then t else 0) +
          sum n (fun x => if (true,x) = (true,as) then t else 0) = t
      simp [ih, sum_const]

def walsh (n : Nat) (s : Cube n → Int) (u : Cube n) : Int :=
  sum n (fun x => s x * char n u x)

def mixed (n : Nat) (s : Cube n → Int) (a u : Cube n) : Int :=
  sum n (fun x => s x * s (add n x a) * char n u x)

/-- Mixed products of Walsh coefficients are the Walsh transform of a modulated
autocorrelation. This identity holds for arbitrary integer tables. -/
theorem mixed_product (n : Nat) (s : Cube n → Int) (u v : Cube n) :
    sum n (fun a => mixed n s a u * char n v a) =
      walsh n s v * walsh n s (add n v u) := by
  unfold mixed walsh
  simp only [← sum_mul_right]
  rw [sum_swap]
  conv =>
    lhs
    congr
    next =>
      intro x
      rw [← sum_translate n x
        (fun a => s x * s (add n x a) * char n u x * char n v a)]
  simp only [add_cancel, char_add]
  have hh (x y : Cube n) :
      s x * s y * char n u x * (char n v x * char n v y) =
        (s x * char n (add n v u) x) * (s y * char n v y) := by
    rw [char_symmetric n (add n v u) x, char_add, char_symmetric n x v, char_symmetric n x u]
    ac_rfl
  simp only [hh, sum_mul_left, sum_mul_right]
  ac_rfl

/-- Unnormalized Walsh inversion over the binary cube. -/
theorem walsh_inversion (n : Nat) (s : Cube n → Int) (x : Cube n) :
    walsh n (walsh n s) x = (2 : Int)^n * s x := by
  unfold walsh
  simp only [← sum_mul_right]
  rw [sum_swap]
  conv =>
    lhs
    congr
    next =>
      intro y
      congr
      next =>
        intro u
        rw [char_symmetric n x u, Int.mul_assoc, ← char_add, char_symmetric n u (add n y x), add_comm n y x]
  -- The inner sum is supported exactly at y=x.
  simp only [sum_mul_left, sum_char]
  have ha (y : Cube n) : add n x y = zero n ↔ y = x := by
    constructor
    · intro h
      have hh := congrArg (add n x) h
      rwa [add_cancel, add_zero] at hh
    · intro h
      subst y
      simpa only [add_zero] using add_cancel n x (zero n)
  simp only [ha]
  have hb (y : Cube n) :
      s y * (if y = x then (2 : Int)^n else 0) =
        if y = x then (2 : Int)^n * s x else 0 := by
    split <;> simp_all [Int.mul_comm]
  simp only [hb, sum_spike]

def derivative (n : Nat) (s : Cube n → Int) (a : Cube n) : Cube n → Int :=
  fun x => s x * s (add n x a)

/-- The sign of the second Boolean derivative is the product of four signs.
Balance says exactly that its integer sum vanishes. -/
def SecondOrderBalanced (n : Nat) (s : Cube n → Int) : Prop :=
  (∀ x, s x * s x = 1) ∧
  ∀ a b : Cube n, a ≠ zero n → b ≠ zero n → b ≠ a →
    sum n (derivative n (derivative n s a) b) = 0

theorem add_self (n : Nat) (x : Cube n) : add n x x = zero n := by
  simpa only [add_zero] using add_cancel n x (zero n)

/-- First-derivative Walsh squares, obtained directly from the balance hypothesis
rather than assuming the existence of a bent quotient. -/
theorem derivative_walsh_square {n : Nat} {s : Cube n → Int}
    (h : SecondOrderBalanced n s) (a u : Cube n) (ha : a ≠ zero n) :
    mixed n s a u * mixed n s a u = (2 : Int)^n * (1 + char n u a) := by
  let d := derivative n s a
  have hd (x : Cube n) : d x * d x = 1 := by
    unfold d derivative
    rw [show (s x * s (add n x a)) * (s x * s (add n x a)) =
      (s x*s x)*(s (add n x a)*s (add n x a)) by ac_rfl, h.1, h.1, Int.one_mul]
  have htrans (x : Cube n) : d (add n x a) = d x := by
    unfold d derivative
    have hxa : add n (add n x a) a = x := by
      rw [add_comm n x a, add_comm n (add n a x) a, add_cancel]
    rw [hxa, Int.mul_comm]
  have hcor (b : Cube n) :
      mixed n d b (zero n) = if b = zero n ∨ b = a then (2 : Int)^n else 0 := by
    unfold mixed
    simp only [char_zero, Int.mul_one]
    by_cases hz : b = zero n
    · subst b; simp only [add_zero, hd, sum_const, Int.mul_one, true_or, if_true]
    · by_cases hb : b = a
      · subst b; simp only [htrans, hd, sum_const, Int.mul_one, or_true, if_true]
      · simp only [hz, hb, or_false, if_false]
        exact h.2 a b ha hz hb
  have hm := mixed_product n d (zero n) u
  rw [add_zero] at hm
  change _ = mixed n s a u * mixed n s a u at hm
  rw [← hm]
  simp only [hcor]
  have he (b : Cube n) :
      (if b = zero n ∨ b = a then (2 : Int)^n else 0) * char n u b =
        (if b = zero n then (2 : Int)^n else 0) +
        (if b = a then (2 : Int)^n * char n u a else 0) := by
    by_cases h0 : b = zero n
    · subst b
      rw [char_symmetric n u (zero n), char_zero]
      simp [ha, Ne.symm ha]
    · by_cases hb : b = a
      · subst b; simp [ha]
      · simp [h0,hb]
  simp only [he, sum_add, sum_spike, Int.mul_add, Int.mul_one]

private theorem pow_add_int (a : Int) (m n : Nat) : a ^ (m+n) = a^m * a^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ, Int.pow_succ, ih, Int.pow_succ, Int.mul_assoc]

theorem sum_mod_two (n : Nat) (f g : Cube n → Int)
    (h : ∀ x, f x % 2 = g x % 2) : sum n f % 2 = sum n g % 2 := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    simp only [sum]
    have hf := Int.add_emod (sum n (fun x => f (false,x))) (sum n (fun x => f (true,x))) 2
    have hg := Int.add_emod (sum n (fun x => g (false,x))) (sum n (fun x => g (true,x))) 2
    rw [hf, hg, ih _ _ (fun x => h (false,x)), ih _ _ (fun x => h (true,x))]

private theorem char_mod_two (n : Nat) (u v : Cube n) : char n u v % 2 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨u,us⟩ := u
    obtain ⟨v,vs⟩ := v
    have hb (b : Bool) : bitSign b % 2 = 1 := by cases b <;> decide
    simp only [char]
    rw [Int.mul_emod,hb,ih,Int.one_mul]
    decide

private theorem exists_nonzero (n : Nat) (hn : n > 0) : ∃ a : Cube n, a ≠ zero n := by
  cases n with
  | zero => omega
  | succ n =>
    refine ⟨(true,zero n),?_⟩
    change (true,zero n) ≠ (false,zero n)
    simp

theorem eq_or_neg_of_equal_square (x y : Int) (h : x*x = y*y) :
    x = y ∨ x = -y := by
  have h0 : (x-y)*(x+y) = 0 := by
    rw [Int.sub_mul,Int.mul_add,Int.mul_add,Int.mul_comm y x]
    omega
  rcases Int.mul_eq_zero.mp h0 with h | h
  · left; omega
  · right; omega

/-- The balance hypothesis alone already forces the dimension to be 3 mod 4
and every Walsh coefficient to have the same exact power of two. -/
theorem walsh_common_valuation {n : Nat} {s : Cube n → Int}
    (h : SecondOrderBalanced n s) (hn : 3 ≤ n) :
    ∃ k : Nat, 0 < k ∧ n = 4*k-1 ∧
      ∀ v : Cube n, ∃ w : Int, w % 2 = 1 ∧ walsh n s v = (2 : Int)^k*w := by
  have nonzero := exists_nonzero n (by omega)
  obtain ⟨a0,ha0⟩ := nonzero
  have ha := derivative_walsh_square h a0 (zero n) ha0
  rw [char_zero] at ha
  have hsum : (1 : Int) + 1 = 2 := by decide
  rw [hsum, ← Int.pow_succ, ← Int.mul_one ((2 : Int)^(n+1))] at ha
  obtain ⟨m, _, _, hm, _⟩ := SecondOrderBentCore.square_to_twoPow _ (n+1) 1 (by decide) ha
  have hpm : (2 : Int)^(n+1) = (2 : Int)^m * (2 : Int)^m := by
    rw [← pow_add_int, show m+m=n+1 by omega]
  have hmle : m ≤ n := by omega
  let E : Cube n → Int := fun a => if a = zero n then 0 else mixed n s a (zero n) / (2 : Int)^m
  have hpowpos : (0 : Int) < (2 : Int)^m := Int.pow_pos (by decide)
  have hM (a : Cube n) (ha : a ≠ zero n) :
      mixed n s a (zero n) = (2 : Int)^m * E a ∧ E a % 2 = 1 := by
    have hs := derivative_walsh_square h a (zero n) ha
    rw [char_zero,hsum,← Int.pow_succ,hpm] at hs
    rcases eq_or_neg_of_equal_square _ _ hs with he | he
    · simp [E,ha,he,Int.ne_of_gt hpowpos]
    · simp [E,ha,he,Int.ne_of_gt hpowpos]
  have hzero : mixed n s (zero n) (zero n) = (2 : Int)^n := by
    simp only [mixed,add_zero,char_zero,Int.mul_one,h.1,sum_const]
  let B (v : Cube n) : Int := sum n (fun a => E a * char n v a)
  have hB (v : Cube n) : B v % 2 = 1 := by
    let g : Cube n → Int := fun a => 1 - (if a = zero n then 1 else 0)
    have ht (a : Cube n) : (E a * char n v a)%2 = g a%2 := by
      by_cases hz : a = zero n
      · simp [E,g,hz]
      · rw [Int.mul_emod, (hM a hz).2, char_mod_two]
        simp [g,hz]
    unfold B
    rw [sum_mod_two n _ g ht]
    have hgg : g = (fun a => 1 + if a = zero n then -1 else 0) := by
      funext a
      by_cases hz : a = zero n <;> simp [g,hz]
    rw [hgg]
    rw [sum_add,sum_const,sum_spike,Int.mul_one]
    obtain ⟨j,hj⟩ : ∃ j, n = j+1 := ⟨n-1,by omega⟩
    rw [hj,Int.pow_succ]
    omega
  have hmix (a v : Cube n) :
      mixed n s a (zero n) * char n v a =
        (if a = zero n then (2 : Int)^n else 0) + (2 : Int)^m * (E a*char n v a) := by
    by_cases hz : a = zero n
    · subst a
      rw [hzero, char_symmetric n v (zero n), char_zero]
      simp [E]
    · simp only [hz,if_false,Int.zero_add]
      rw [(hM a hz).1,Int.mul_assoc]
  have hprefix : n-m > 0 := by omega
  let T (v : Cube n) := (2 : Int)^(n-m) + B v
  have hT (v : Cube n) : T v % 2 = 1 := by
    obtain ⟨j,hj⟩ : ∃ j, n-m = j+1 := ⟨n-m-1,by omega⟩
    unfold T
    rw [hj,Int.pow_succ]
    have := hB v
    omega
  have H (v : Cube n) : walsh n s v * walsh n s v = (2 : Int)^m * T v := by
    have hh := mixed_product n s (zero n) v
    rw [add_zero] at hh
    rw [← hh]
    simp only [hmix,sum_add,sum_spike,sum_mul_left]
    change (2 : Int)^n + (2 : Int)^m * B v = _
    rw [show (2 : Int)^n = (2 : Int)^m*(2 : Int)^(n-m) by
      rw [← pow_add_int]; congr 1; omega]
    exact (Int.mul_add _ _ _).symm
  obtain ⟨k,b,hb,hk,_⟩ := SecondOrderBentCore.square_to_twoPow _ m _ (hT (zero n)) (H (zero n))
  refine ⟨k,by omega,by omega,?_⟩
  intro v
  obtain ⟨r,w,hw,hr,hv⟩ := SecondOrderBentCore.square_to_twoPow _ m _ (hT v) (H v)
  have : r = k := by omega
  exact ⟨w,hw,by simpa only [this] using hv⟩

theorem char_sign (n : Nat) (u a : Cube n) :
    char n u a = 1 ∨ char n u a = -1 := by
  induction n with
  | zero => exact Or.inl rfl
  | succ n ih =>
    obtain ⟨u,us⟩ := u
    obtain ⟨a,as⟩ := a
    rcases ih us as with h|h <;> cases u <;> cases a <;>
      simp [char, bitSign,h]

theorem sum_zero (n : Nat) : sum n (fun _ => 0) = 0 := by
  simp [sum_const]

theorem sum_neg (n : Nat) (f : Cube n → Int) :
    sum n (fun a => -f a) = -sum n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum,ih]; omega

theorem sum_sub (n : Nat) (f g : Cube n → Int) :
    sum n (fun a => f a - g a) = sum n f - sum n g := by
  simp only [Int.sub_eq_add_neg,sum_add,sum_neg]

private theorem sum_mod_eight (n : Nat) (f g : Cube n → Int)
    (h : ∀ x, f x % 8 = g x % 8) : sum n f % 8 = sum n g % 8 := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    simp only [sum]
    have hf := Int.add_emod (sum n (fun x => f (false,x))) (sum n (fun x => f (true,x))) 8
    have hg := Int.add_emod (sum n (fun x => g (false,x))) (sum n (fun x => g (true,x))) 8
    rw [hf, hg, ih _ _ (fun x => h (false,x)), ih _ _ (fun x => h (true,x))]

private theorem sum_char_mod_eight (n : Nat) (hn : n ≥ 3) (v : Cube n) :
    sum n (char n v) % 8 = 0 := by
  rw [sum_char]; split
  · rw [show n = (n-3)+3 by omega, pow_add_int]
    change ((2 : Int)^(n-3)*8)%8 = 0
    omega
  · decide

/-- Modulo four, the Walsh transform of a table of signs on a character
hyperplane is constant, provided the table vanishes on its complement. -/
theorem hyperplane_sign_sum_mod_four (n : Nat) (hn : n ≥ 3) (e : Cube n → Int)
    (u v : Cube n)
    (he : ∀ a, if char n u a = 1 then a = zero n ∨ e a = 1 ∨ e a = -1 else e a = 0) :
    sum n (fun a => e a * char n v a) % 4 = sum n e % 4 := by
  let f (a : Cube n) := 2*(e a * char n v a-e a)
  let g (a : Cube n) := (1+char n u a)*(1-char n v a)
  have hf (a : Cube n) : f a % 8 = g a % 8 := by
    have hh := he a
    rcases char_sign n u a with hu|hu <;> rcases char_sign n v a with hv|hv
    · simp [f,g,hu,hv]
    · rw [hu,if_pos rfl] at hh
      rcases hh with hz | hh | hh
      · subst a; rw [char_symmetric n v (zero n),char_zero] at hv; omega
      · simp [f,g,hu,hv,hh] <;> decide
      · simp [f,g,hu,hv,hh] <;> decide
    · have hh0 : e a = 0 := by simpa [hu] using hh
      simp [f,g,hu,hv,hh0] <;> decide
    · have hh0 : e a = 0 := by simpa [hu] using hh
      simp [f,g,hu,hv,hh0] <;> decide
  have hg (a : Cube n) : g a = 1 + char n u a - char n v a - char n (add n u v) a := by
    unfold g
    rw [Int.mul_sub,Int.add_mul,Int.add_mul,Int.mul_one,Int.mul_one,Int.one_mul,
      char_symmetric n (add n u v) a,char_add,char_symmetric n a u,char_symmetric n a v]
    omega
  have hg' : sum n g % 8 = 0 := by
    rw [show g = (fun a => 1 + char n u a - char n v a - char n (add n u v) a) from funext hg]
    simp only [sum_sub,sum_add,sum_const,Int.mul_one]
    have h0 : (2 : Int)^n % 8 = 0 := by
      have h0 := sum_char_mod_eight n hn (zero n)
      rwa [sum_char,if_pos rfl] at h0
    have h1 := sum_char_mod_eight n hn u
    have h2 := sum_char_mod_eight n hn v
    have h3 := sum_char_mod_eight n hn (add n u v)
    omega
  have ht := (sum_mod_eight n f g hf).trans hg'
  simp only [f,sum_mul_left,sum_sub] at ht
  omega

private theorem eq_add_zero_iff (n : Nat) (a b : Cube n) :
    add n a b = zero n ↔ a = b := by
  constructor
  · intro h
    have hh := congrArg (add n a) h
    rw [add_cancel,add_zero] at hh
    exact hh.symm
  · intro h; subst b; exact add_self _ _

/-- The normalized mixed products in CAR-13.3.18 are constant mod four
as the base frequency varies. -/
theorem mixed_mod_four {n k : Nat} {s : Cube n → Int}
    (h : SecondOrderBalanced n s) (hn : n ≥ 3) (hnk : n+1 = 4*k)
    (w : Cube n → Int) (hw : ∀ v, walsh n s v = (2 : Int)^k * w v)
    (u v : Cube n) (hu : u ≠ zero n) :
    (w v * w (add n v u)) % 4 = (w (zero n) * w u) % 4 := by
  let M : Int := (2 : Int)^(2*k)
  have hM : M ≠ 0 := by
    have hp : 0 < M := Int.pow_pos (by decide)
    omega
  let E (a : Cube n) := mixed n s a u / M
  have H (a : Cube n) : mixed n s a u = M * E a ∧
      (if char n u a = 1 then a = zero n ∨ E a = 1 ∨ E a = -1 else E a = 0) := by
    by_cases h0 : a = zero n
    · subst a
      have hz : mixed n s (zero n) u = 0 := by
        simp only [mixed,add_zero,h.1,Int.one_mul,sum_char,if_neg hu]
      rw [hz]
      simp [E,hz,char_symmetric n u (zero n),char_zero]
    · have hh := derivative_walsh_square h a u h0
      rcases char_sign n u a with hc|hc
      · rw [hc,show (1 : Int)+1=2 by decide,← Int.pow_succ,hnk] at hh
        have hn4 : (2 : Int)^(4*k) = M*M := by
          unfold M
          rw [← pow_add_int]
          congr 1
          omega
        rw [hn4] at hh
        rcases eq_or_neg_of_equal_square _ _ hh with ha|ha
        · simp [ha,E,hM,hc]
        · simp [ha,E,hM,hc]
      · rw [hc,show (1 : Int) + (-1)=0 by decide,Int.mul_zero] at hh
        have he : mixed n s a u = 0 := by
          rcases Int.mul_eq_zero.mp hh with hp|hp <;> exact hp
        simp [he,E,hc]
  have hv (v : Cube n) : sum n (fun a => E a * char n v a) = w v*w (add n v u) := by
    have he := mixed_product n s u v
    simp only [fun a => (H a).1, hw] at he
    simp only [Int.mul_assoc,sum_mul_left] at he
    have hp : M = (2 : Int)^k*(2 : Int)^k := by
      unfold M
      rw [← pow_add_int]
      congr 1
      omega
    apply Int.eq_of_mul_eq_mul_left hM
    calc
      _ = ((2 : Int)^k*w v)*((2 : Int)^k*w (add n v u)) := by simpa only [Int.mul_assoc] using he
      _ = _ := by rw [hp]; ac_rfl
  have ht := hyperplane_sign_sum_mod_four n hn E u v (fun a => (H a).2)
  have hzero := hv (zero n)
  simp only [char_zero,Int.mul_one,add_comm n (zero n) u,add_zero] at hzero
  rw [hv,hzero] at ht
  exact ht

def signRep (z : Int) : Int := if z % 4 = 1 then 1 else -1

theorem signRep_sign (z : Int) : signRep z = 1 ∨ signRep z = -1 := by
  unfold signRep
  split <;> simp

private theorem signRep_sq (z : Int) : signRep z * signRep z = 1 := by
  rcases signRep_sign z with h | h <;> rw [h] <;> decide

private theorem signRep_mod (z : Int) (hz : z % 2 = 1) : signRep z % 4 = z % 4 := by
  unfold signRep
  split <;> omega

private theorem signRep_mul_mod (x y : Int) (hx : x % 2 = 1) (hy : y % 2 = 1) :
    (signRep x*signRep y) % 4 = (x*y) % 4 := by
  rw [Int.mul_emod (signRep x),signRep_mod _ hx,signRep_mod _ hy,← Int.mul_emod]

private theorem sign_mul_rep_eq {a b c d : Int}
    (h : (signRep a*signRep b)%4 = (signRep c*signRep d)%4) :
    signRep a*signRep b = signRep c*signRep d := by
  rcases signRep_sign a with ha|ha <;> rcases signRep_sign b with hb|hb <;>
    rcases signRep_sign c with hc|hc <;> rcases signRep_sign d with hd|hd <;>
    simp [ha,hb,hc,hd] at h ⊢

/-- Every signed additive character on the binary cube is a Walsh character. -/
theorem character_representation (n : Nat) (r : Cube n → Int)
    (hs : ∀ v, r v = 1 ∨ r v = -1) (h0 : r (zero n) = 1)
    (hm : ∀ v u, r (add n v u) = r v * r u) :
    ∃ b : Cube n, ∀ v, r v = char n b v := by
  induction n with
  | zero => refine ⟨(), ?_⟩; intro v; cases v; exact h0
  | succ n ih =>
    let t : Cube n → Int := fun x => r (false,x)
    have hm' (v u : Cube n) : t (add n v u) = t v * t u := hm (false,v) (false,u)
    obtain ⟨b,hb⟩ := ih t (fun v => hs (false,v)) h0 hm'
    rcases hs (true,zero n) with h|h
    · refine ⟨(false,b),?_⟩
      intro v; obtain ⟨v,vs⟩ := v
      cases v
      · change r (false,vs) = 1 * char n b vs
        simpa only [Int.one_mul] using hb vs
      · have ha := hm (true,zero n) (false,vs)
        change r (true, add n (zero n) vs) = r (true,zero n) * r (false,vs) at ha
        have hbLocal := hb vs
        rw [add_comm n (zero n) vs,add_zero,h] at ha
        change r (false,vs) = char n b vs at hbLocal
        rw [hbLocal] at ha
        exact ha
    · refine ⟨(true,b),?_⟩
      intro v; obtain ⟨v,vs⟩ := v
      cases v
      · change r (false,vs) = 1 * char n b vs
        simpa only [Int.one_mul] using hb vs
      · have ha := hm (true,zero n) (false,vs)
        change r (true, add n (zero n) vs) = r (true,zero n) * r (false,vs) at ha
        have hbLocal := hb vs
        rw [add_comm n (zero n) vs,add_zero,h] at ha
        change r (false,vs) = char n b vs at hbLocal
        rw [hbLocal] at ha
        exact ha

theorem raw_normalization {n : Nat} (w : Cube n → Int)
    (ho : ∀ v, w v % 2 = 1)
    (hm : ∀ u v, u ≠ zero n →
      (w v * w (add n v u))%4 = (w (zero n)*w u)%4) :
    ∃ b : Cube n, ∀ v, signRep (w v) = signRep (w (zero n))*char n b v := by
  let p := signRep (w (zero n))
  let r (x : Cube n) := p*signRep (w x)
  have hp : p*p = 1 := signRep_sq _
  have h0 : r (zero n) = 1 := hp
  have hr (v : Cube n) : r v = 1 ∨ r v = -1 := by
    rcases signRep_sign (w (zero n)) with h | h <;>
      rcases signRep_sign (w v) with j | j <;> simp [r,p,h,j]
  have hm' (v u : Cube n) : r (add n v u) = r v*r u := by
    by_cases hu : u = zero n
    · subst u; simp [add_zero,h0]
    · have he := hm u v hu
      rw [← signRep_mul_mod _ _ (ho v) (ho (add n v u)),
        ← signRep_mul_mod _ _ (ho (zero n)) (ho u)] at he
      have he := sign_mul_rep_eq he
      have hh : signRep (w (add n v u)) = signRep (w v)*p*signRep (w u) := by
        calc
          _ = signRep (w v)*(signRep (w v)*signRep (w (add n v u))) := by
            rw [← Int.mul_assoc,signRep_sq,Int.one_mul]
          _ = _ := by rw [he]; exact (Int.mul_assoc _ _ _).symm
      unfold r
      rw [hh]
      ac_rfl
  obtain ⟨b,hb⟩ := character_representation n r hr h0 hm'
  refine ⟨b,fun v => ?_⟩
  have he := hb v
  change p*signRep (w v) = char n b v at he
  rw [← he,← Int.mul_assoc,hp,Int.one_mul]

theorem walsh_shift (n : Nat) (s : Cube n → Int) (b v : Cube n) :
    walsh n (fun x => s (add n b x)) v = char n v b * walsh n s v := by
  unfold walsh
  rw [← sum_translate n b (fun x => s (add n b x)*char n v x)]
  simp only [add_cancel,char_add]
  have h (x : Cube n) : s x * (char n v b * char n v x) =
      char n v b * (s x*char n v x) := by ac_rfl
  simp only [h,sum_mul_left]

/-- The Walsh normalization uses a real translation and an overall sign,
not merely arbitrary changes to signs of Walsh coefficients. -/
theorem signed_normalization {n : Nat} {s : Cube n → Int}
    (h : SecondOrderBalanced n s) (hn : n ≥ 3) :
    ∃ k : Nat, 0 < k ∧ n = 4*k-1 ∧ ∃ p : Int, (p = 1 ∨ p = -1) ∧
      ∃ b : Cube n, ∃ w : Cube n → Int,
      (∀ v, w v % 4 = 1) ∧
      (∀ v, walsh n (fun x => p*s (add n b x)) v = (2 : Int)^k*w v) := by
  classical
  obtain ⟨k,hkp,hnk,H⟩ := walsh_common_valuation h hn
  let w0 (v : Cube n) := Classical.choose (H v)
  have ho (v : Cube n) : w0 v % 2 = 1 := (Classical.choose_spec (H v)).1
  have hw (v : Cube n) : walsh n s v = (2 : Int)^k*w0 v := (Classical.choose_spec (H v)).2
  have hm := mixed_mod_four h hn (by omega : n+1 = 4*k) w0 hw
  obtain ⟨b,hb⟩ := raw_normalization w0 ho hm
  let p := signRep (w0 (zero n))
  let w (v : Cube n) := signRep (w0 v)*w0 v
  refine ⟨k,hkp,hnk,p,signRep_sign _,b,w,?_,?_⟩
  · intro v
    have hh := signRep_mod _ (ho v)
    change (signRep (w0 v)*w0 v)%4 = 1
    rw [Int.mul_emod,← hh]
    rw [← Int.mul_emod,signRep_sq]
    decide
  · intro v
    unfold walsh
    simp only [Int.mul_assoc,sum_mul_left]
    change p * walsh n (fun x => s (add n b x)) v = _
    rw [walsh_shift, hw, char_symmetric n v b, ← Int.mul_assoc, ← hb v]
    unfold w
    ac_rfl

private theorem add_assoc (n : Nat) (a b c : Cube n) :
    add n a (add n b c) = add n (add n a b) c := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨a,as⟩ := a; obtain ⟨b,bs⟩ := b; obtain ⟨c,cs⟩ := c
    cases a <;> cases b <;> cases c <;> simp [add,ih]

theorem balanced_shift_sign {n : Nat} {s : Cube n → Int} (h : SecondOrderBalanced n s)
    (b : Cube n) (p : Int) (hp : p*p=1) :
    SecondOrderBalanced n (fun x => p*s (add n b x)) := by
  constructor
  · intro x
    rw [show p*s (add n b x)*(p*s (add n b x)) =
      (p*p)*(s (add n b x)*s (add n b x)) by ac_rfl, hp,h.1,Int.one_mul]
  · intro a c ha hc hca
    have he (x : Cube n) : derivative n (fun y => p*s (add n b y)) a x =
        derivative n s a (add n b x) := by
      unfold derivative
      simp only
      rw [add_assoc,show p*s (add n b x)*(p*s (add n (add n b x) a)) =
        (p*p)*(s (add n b x)*s (add n (add n b x) a)) by ac_rfl,hp,Int.one_mul]
    have he' (x : Cube n) :
        derivative n (derivative n (fun y => p*s (add n b y)) a) c x =
        derivative n (derivative n s a) c (add n b x) := by
      unfold derivative
      simp only
      rw [show p*s (add n b x)*(p*s (add n b (add n x a))) = derivative n s a (add n b x) from he x,
        show p*s (add n b (add n x c))*(p*s (add n b (add n (add n x c) a))) =
          derivative n s a (add n b (add n x c)) from he (add n x c)]
      rw [add_assoc n b x c]
      rfl
    rw [show derivative n (derivative n (fun y => p*s (add n b y)) a) c =
      (fun x => derivative n (derivative n s a) c (add n b x)) from funext he',sum_translate]
    exact h.2 a c ha hc hca

theorem square_spectrum {n k : Nat} {s : Cube n → Int}
    (h : SecondOrderBalanced n s) (hnk : n+1 = 4*k)
    {w : Cube n → Int} (hw : ∀ v, walsh n s v = (2 : Int)^k*w v) :
    ∃ e : Cube n → Int, (∀ a, a ≠ zero n → e a = 1 ∨ e a = -1) ∧
      (∀ v, w v*w v = walsh n e v) := by
  let M : Int := (2 : Int)^(2*k)
  have hMn : M ≠ 0 := Int.ne_of_gt (Int.pow_pos (by decide))
  have hM : M = (2 : Int)^k*(2 : Int)^k := by
    unfold M; rw [← pow_add_int]; congr 1; omega
  let e (a : Cube n) := if a = zero n then (2 : Int)^(n-2*k)
      else mixed n s a (zero n)/M
  have hE (a : Cube n) : mixed n s a (zero n) = M*e a ∧
      (a ≠ zero n → e a = 1 ∨ e a = -1) := by
    by_cases hz : a = zero n
    · subst a
      have ht : mixed n s (zero n) (zero n) = (2 : Int)^n := by
        simp [mixed,add_zero,h.1,char_zero,sum_const]
      constructor
      · simp only [e,ht,if_pos rfl]
        change (2 : Int)^n = (2 : Int)^(2*k)*(2 : Int)^(n-2*k)
        rw [← pow_add_int]
        congr 1
        omega
      · intro h; exact False.elim (h rfl)
    · have hh := derivative_walsh_square h a (zero n) hz
      rw [char_zero,show (1 : Int)+1=2 by decide,← Int.pow_succ,hnk] at hh
      have hp : (2 : Int)^(4*k) = M*M := by
        unfold M; rw [← pow_add_int]; congr 1; omega
      rw [hp] at hh
      rcases eq_or_neg_of_equal_square _ _ hh with he|he
      · simp [e,hz,he,hMn]
      · simp [e,hz,he,hMn]
  refine ⟨e,fun a => (hE a).2,fun v => ?_⟩
  have he := mixed_product n s (zero n) v
  simp only [fun a => (hE a).1,add_zero,hw,Int.mul_assoc,sum_mul_left] at he
  apply Int.eq_of_mul_eq_mul_left hMn
  unfold walsh
  calc
    _ = (2 : Int)^k * (w v * (2^k*w v)) := by rw [hM]; ac_rfl
    _ = _ := he.symm

#print axioms signed_normalization
#print axioms mixed_mod_four
#print axioms walsh_common_valuation
#print axioms derivative_walsh_square
#print axioms mixed_product
#print axioms walsh_inversion
end CryptoOpenProblems.SecondOrderBentWalsh

import CryptoOpenProblems.SecondOrderBentWalsh

namespace CryptoOpenProblems.SecondOrderBentWalsh

def rank : (n : Nat) → Cube n → Nat
  | 0, _ => 0
  | n+1, (b,x) => (if b then 1 else 0) + rank n x

def ones : (n : Nat) → Cube n
  | 0 => ()
  | n+1 => (true,ones n)

def union : (n : Nat) → Cube n → Cube n → Cube n
  | 0, _, _ => ()
  | n+1, (b,x), (c,y) => (b || c,union n x y)

def mon : (n : Nat) → Cube n → Cube n → Int
  | 0, _, _ => 1
  | n+1, (m,a), (v,b) => (if m && !v then 0 else 1) * mon n a b

def coeff : (n : Nat) → (Cube n → Int) → Cube n → Int
  | 0, f, _ => f ()
  | n+1, f, (false,I) => coeff n (fun x => f (false,x)) I
  | n+1, f, (true,I) => coeff n (fun x => f (true,x)-f (false,x)) I

theorem coeff_add (n : Nat) (f g : Cube n → Int) (a : Cube n) :
    coeff n (fun x => f x+g x) a = coeff n f a + coeff n g a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨a,as⟩ := a
    cases a
    · exact ih _ _ _
    · change coeff n (fun x => (f (true,x)+g (true,x))-(f (false,x)+g (false,x))) as = _
      have h (x : Cube n) :
          (f (true,x)+g (true,x))-(f (false,x)+g (false,x)) =
          (f (true,x)-f (false,x))+(g (true,x)-g (false,x)) := by omega
      simp only [h]
      exact ih _ _ _

theorem coeff_mul_left (n : Nat) (f : Cube n → Int) (a : Cube n) (c : Int) :
    coeff n (fun x => c*f x) a = c*coeff n f a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨a,as⟩ := a
    cases a
    · exact ih _ _
    · change coeff n (fun x => c*f (true,x)-c*f (false,x)) as = _
      simp only [← Int.mul_sub]
      exact ih _ _

theorem coeff_sub (n : Nat) (f g : Cube n → Int) (a : Cube n) :
    coeff n (fun x => f x-g x) a = coeff n f a - coeff n g a := by
  simp only [Int.sub_eq_add_neg, ← Int.neg_one_mul (g _)]
  rw [coeff_add,coeff_mul_left,Int.neg_one_mul]

theorem coeff_sum (n m : Nat) (f : Cube m → Cube n → Int) (a : Cube n) :
    coeff n (fun x => sum m (fun y => f y x)) a =
      sum m (fun y => coeff n (f y) a) := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [sum,coeff_add,ih]

theorem rank_zero (n : Nat) (a : Cube n) : rank n a = 0 ↔ a = zero n := by
  induction n with
  | zero => cases a; simp [rank,zero]
  | succ n ih =>
    obtain ⟨b,a⟩ := a
    cases b
    · change 0 + rank n a = 0 ↔ (false,a) = (false,zero n)
      simp [ih]
    · change 1 + rank n a = 0 ↔ (true,a) = (false,zero n)
      rw [Prod.mk.injEq]; simp <;> omega

theorem rank_top (n : Nat) (a : Cube n) : rank n a ≤ n ∧ (rank n a = n ↔ a = ones n) := by
  induction n with
  | zero => cases a; simp [rank,ones]
  | succ n ih =>
    obtain ⟨b,a⟩ := a
    have h := ih a
    cases b
    · change 0+rank n a ≤ n+1 ∧ (0+rank n a = n+1 ↔ (false,a) = (true,ones n))
      rw [Prod.mk.injEq]
      simp only [Nat.zero_add,Bool.false_eq_true,false_and,iff_false]
      omega
    · change 1+rank n a ≤ n+1 ∧ (1+rank n a = n+1 ↔ (true,a) = (true,ones n))
      simp only [Prod.mk.injEq, true_and]
      rw [← h.2]
      omega

theorem coeff_const (n : Nat) (a : Cube n) (z : Int) :
    coeff n (fun _ => z) a = if a = zero n then z else 0 := by
  induction n generalizing z with
  | zero => cases a; simp [coeff,zero]
  | succ n ih =>
    obtain ⟨b,a⟩ := a
    cases b
    · change coeff n (fun _ => z) a = if (false,a) = (false,zero n) then z else 0
      simp [ih]
    · change coeff n (fun _ => z-z) a = if (true,a) = (false,zero n) then z else 0
      simp [ih]

theorem coeff_eval (n : Nat) (f : Cube n → Int) (x : Cube n) :
    sum n (fun I => coeff n f I * mon n I x) = f x := by
  induction n with
  | zero => cases x; simp [sum,coeff,mon]
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    cases b
    · change sum n (fun I => coeff n (fun y => f (false,y)) I * (1*mon n I x)) +
          sum n (fun I => coeff n (fun y => f (true,y)-f (false,y)) I * (0*mon n I x)) = _
      simp only [Int.one_mul,Int.zero_mul,Int.mul_zero,sum_zero,Int.add_zero]
      exact ih _ _
    · change sum n (fun I => coeff n (fun y => f (false,y)) I * (1*mon n I x)) +
          sum n (fun I => coeff n (fun y => f (true,y)-f (false,y)) I * (1*mon n I x)) = _
      simp only [Int.one_mul]
      rw [ih,ih]
      omega

theorem mon_mul (n : Nat) (I J x : Cube n) :
    mon n I x*mon n J x = mon n (union n I J) x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨i,I⟩ := I
    obtain ⟨j,J⟩ := J
    obtain ⟨b,x⟩ := x
    cases i <;> cases j <;> cases b <;> simp [mon,union,ih]

private theorem coeff_mon (n : Nat) (I J : Cube n) :
    coeff n (mon n I) J = if I = J then 1 else 0 := by
  induction n with
  | zero => cases I; cases J; rfl
  | succ n ih =>
    obtain ⟨i,I⟩ := I
    obtain ⟨j,J⟩ := J
    cases i <;> cases j
    · change coeff n (fun x => 1*mon n I x) J = if (false,I) = (false,J) then 1 else 0
      simpa using ih I J
    · change coeff n (fun x => 1*mon n I x-1*mon n I x) J =
        if (false,I) = (true,J) then 1 else 0
      simp [coeff_const]
    · change coeff n (fun x => 0*mon n I x) J = if (true,I) = (false,J) then 1 else 0
      simp [coeff_const]
    · change coeff n (fun x => 1*mon n I x-0*mon n I x) J =
        if (true,I) = (true,J) then 1 else 0
      simpa using ih I J

/-- Boolean-cube multiplication uses union convolution on its numerical
multilinear coefficients. -/
theorem coeff_mul (n : Nat) (f g : Cube n → Int) (I : Cube n) :
    coeff n (fun v => f v*g v) I =
      sum n (fun J => sum n (fun K =>
        if union n J K = I then coeff n f J * coeff n g K else 0)) := by
  have he (v : Cube n) :
      f v*g v = sum n (fun J => sum n (fun K =>
        (coeff n f J*coeff n g K)*mon n (union n J K) v)) := by
    rw [← coeff_eval n f v, ← coeff_eval n g v, ← sum_mul_right]
    congr
    funext J
    rw [← sum_mul_left]
    congr
    funext K
    rw [← mon_mul]
    ac_rfl
  rw [show (fun v => f v*g v) = _ from funext he, coeff_sum]
  congr
  funext J
  rw [coeff_sum]
  congr
  funext K
  rw [coeff_mul_left,coeff_mon]
  split <;> simp_all

theorem coeff_char (n : Nat) (u I : Cube n) :
    coeff n (char n u) I = (-2 : Int)^rank n I * mon n I u := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨b,u⟩ := u; obtain ⟨c,I⟩ := I
    cases b <;> cases c
    · change coeff n (fun x => 1*char n u x) I = (-2 : Int)^(0+rank n I)*(1*mon n I u)
      simpa using ih u I
    · change coeff n (fun x => 1*char n u x-1*char n u x) I =
        (-2 : Int)^(1+rank n I)*(0*mon n I u)
      simp [coeff_const]
    · change coeff n (fun x => 1*char n u x) I = (-2 : Int)^(0+rank n I)*(1*mon n I u)
      simpa using ih u I
    · change coeff n (fun x => (-1)*char n u x-1*char n u x) I =
        (-2 : Int)^(1+rank n I)*(1*mon n I u)
      have he : (fun x => (-1)*char n u x-1*char n u x) =
          (fun x => (-2)*char n u x) := by funext x; omega
      rw [he,coeff_mul_left,ih,Nat.add_comm 1 (rank n I),Int.pow_succ,Int.one_mul]
      ac_rfl

theorem coeff_top (n : Nat) (f : Cube n → Int) :
    coeff n f (ones n) = (-1 : Int)^n * walsh n f (ones n) := by
  induction n with
  | zero => simp [ones, coeff, walsh, sum, char]
  | succ n ih =>
    change coeff n (fun x => f (true,x)-f (false,x)) (ones n) =
      (-1 : Int)^(n+1) *
        (sum n (fun x => f (false,x)*(1*char n (ones n) x)) +
         sum n (fun x => f (true,x)*((-1)*char n (ones n) x)))
    rw [coeff_sub,ih,ih,Int.pow_succ]
    simp only [Int.one_mul]
    unfold walsh
    have he (x : Cube n) : f (true,x)*((-1)*char n (ones n) x) =
        -(f (true,x)*char n (ones n) x) := by simp [Int.neg_mul, Int.mul_neg]
    simp only [he,sum_neg,← Int.mul_sub]
    rw [Int.mul_assoc,show ∀ t : Int, -1*t = -t from by intro t; simp]
    congr 1
    omega

private theorem pow_add_int (a : Int) (m n : Nat) : a^(m+n)=a^m*a^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ,Int.pow_succ,ih,Int.pow_succ,Int.mul_assoc]

private theorem twoPow_dvd_mono {m n : Nat} (h : m ≤ n) :
    (2 : Int)^m ∣ 2^n := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
  exact ⟨2^k,by rw [hk,pow_add_int]⟩

private theorem dvd_mul_both {a b c d : Int} (h : a ∣ b) (j : c ∣ d) :
    a*c ∣ b*d := by
  obtain ⟨x,rfl⟩ := h; obtain ⟨y,rfl⟩ := j
  exact ⟨x*y,by ac_rfl⟩

theorem sum_dvd (n : Nat) (f : Cube n → Int) (d : Int)
    (h : ∀ a, d ∣ f a) : d ∣ sum n f := by
  induction n with
  | zero => exact h ()
  | succ n ih => exact Int.dvd_add (ih _ (fun a => h (false,a))) (ih _ (fun a => h (true,a)))

def code : (n : Nat) → Cube n → Nat
  | 0, _ => 0
  | n+1, (b,x) => 2*code n x + (if b then 1 else 0)

theorem code_inj (n : Nat) (x y : Cube n) (h : code n x = code n y) : x = y := by
  induction n with
  | zero => cases x; cases y; rfl
  | succ n ih =>
    obtain ⟨a,x⟩ := x; obtain ⟨b,y⟩ := y
    cases a <;> cases b <;> simp [code] at h
    · have := ih x y (by omega); subst y; rfl
    · omega
    · omega
    · have := ih x y (by omega); subst y; rfl

theorem union_comm (n : Nat) (I J : Cube n) : union n I J = union n J I := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨a,I⟩ := I; obtain ⟨b,J⟩ := J
    cases a <;> cases b <;> simp [union,ih]

theorem union_zero (n : Nat) (I : Cube n) : union n I (zero n) = I := by
  induction n with
  | zero => cases I; rfl
  | succ n ih =>
    obtain ⟨a,I⟩ := I
    simp [union,zero,ih]

theorem union_self (n : Nat) (I : Cube n) : union n I I = I := by
  induction n with
  | zero => cases I; rfl
  | succ n ih =>
    obtain ⟨a,I⟩ := I
    simp [union,ih]

theorem rank_union_le (n : Nat) (a b : Cube n) :
    rank n (union n a b) ≤ rank n a + rank n b := by
  induction n with
  | zero => change 0 ≤ 0+0; omega
  | succ n ih =>
    obtain ⟨a,x⟩ := a; obtain ⟨b,y⟩ := b
    have h := ih x y
    cases a <;> cases b <;> simp [rank,union] <;> omega

theorem rank_union_eq_left (n : Nat) (a b : Cube n) :
    rank n a ≤ rank n (union n a b) ∧
      (rank n a = rank n (union n a b) → a = union n a b) := by
  induction n with
  | zero => cases a; cases b; exact ⟨Nat.le_refl _,fun _ => rfl⟩
  | succ n ih =>
    obtain ⟨a,x⟩ := a; obtain ⟨b,y⟩ := b
    obtain ⟨hle,heq⟩ := ih x y
    cases a <;> cases b
    · change 0+rank n x ≤ 0+rank n (union n x y) ∧
          (0+rank n x = 0+rank n (union n x y) → (false,x)=(false,union n x y))
      exact ⟨by omega,fun h => congrArg (Prod.mk false) (heq (by omega))⟩
    · change 0+rank n x ≤ 1+rank n (union n x y) ∧
          (0+rank n x = 1+rank n (union n x y) → (false,x)=(true,union n x y))
      exact ⟨by omega,fun h => False.elim (by omega)⟩
    · change 1+rank n x ≤ 1+rank n (union n x y) ∧
          (1+rank n x = 1+rank n (union n x y) → (true,x)=(true,union n x y))
      exact ⟨by omega,fun h => congrArg (Prod.mk true) (heq (by omega))⟩
    · change 1+rank n x ≤ 1+rank n (union n x y) ∧
          (1+rank n x = 1+rank n (union n x y) → (true,x)=(true,union n x y))
      exact ⟨by omega,fun h => congrArg (Prod.mk true) (heq (by omega))⟩

private def lower (n : Nat) (i j : Cube n) : Prop := union n i j = i ∧ j ≠ i

private instance (n : Nat) (i j : Cube n) : Decidable (lower n i j) :=
  inferInstanceAs (Decidable (union n i j = i ∧ j ≠ i))

private def offPair (n : Nat) (c : Cube n → Int) (i j k : Cube n) : Int :=
  if j ≠ i ∧ k ≠ i ∧ union n j k = i ∧ code n j < code n k then c j*c k else 0

private def subSum (n : Nat) (c : Cube n → Int) (i : Cube n) : Int :=
  sum n (fun j => if lower n i j then c j else 0)

private theorem term_split (n : Nat) (c : Cube n → Int) (i j k : Cube n) :
    (if union n j k = i then c j*c k else 0) =
      (if j = i ∧ k = i then c i*c i else 0) +
      (if j = i ∧ lower n i k then c i*c k else 0) +
      (if k = i ∧ lower n i j then c j*c i else 0) +
      offPair n c i j k + offPair n c i k j := by
  by_cases hj : j = i
  · subst j
    by_cases hk : k = i
    · subst k; simp [lower,offPair,union_self]
    · simp [lower,offPair,hk]
  · by_cases hk : k = i
    · subst k; simp [lower,offPair,hj,union_comm n j i]
    · by_cases hh : union n j k = i
      · have hh' := hh
        rw [union_comm] at hh'
        have hne : code n j ≠ code n k := by
          intro he
          have hx := code_inj _ _ _ he
          subst k
          rw [union_self] at hh
          exact hj hh
        rcases Nat.lt_or_gt_of_ne hne with hl|hl
        · have hnl : ¬code n k < code n j := by omega
          simp [hj,hk,hh,hh',offPair,hl,hnl]
        · have hnl : ¬code n j < code n k := by omega
          simp [hj,hk,hh,hh',offPair,hl,hnl,Int.mul_comm]
      · have hh' : union n k j ≠ i := by rw [union_comm]; exact hh
        simp [hj,hk,hh,hh',offPair]

private theorem square_eq_coeff (n : Nat) (f : Cube n → Int) (i : Cube n) :
    coeff n (fun v => f v*f v) i =
      coeff n f i * (2*subSum n (coeff n f) i+coeff n f i) +
      2 * sum n (fun j => sum n (fun k => offPair n (coeff n f) i j k)) := by
  rw [coeff_mul]
  simp only [term_split,sum_add]
  have diag (j k : Cube n) :
      (if j = i ∧ k = i then coeff n f i * coeff n f i else 0) =
        if j = i then (if k = i then coeff n f i * coeff n f i else 0) else 0 := by
    by_cases h : j = i <;> simp [h]
  have left (j k : Cube n) :
      (if j = i ∧ lower n i k then coeff n f i * coeff n f k else 0) =
        if j = i then coeff n f i * (if lower n i k then coeff n f k else 0) else 0 := by
    by_cases h : j = i <;> by_cases h' : lower n i k <;> simp [h,h']
  have right (j k : Cube n) :
      (if k = i ∧ lower n i j then coeff n f j * coeff n f i else 0) =
        if k = i then (if lower n i j then coeff n f j else 0)*coeff n f i else 0 := by
    by_cases h : k = i <;> by_cases h' : lower n i j <;> simp [h,h']
  simp only [diag,left,right]
  have sp (j : Cube n) (t : Int) : sum n (fun k => if j = i then (if k = i then t else 0) else 0) =
      if j = i then t else 0 := by
    by_cases h : j = i <;> simp [h,sum_spike,sum_zero]
  simp only [sp,sum_spike]
  have lp (j : Cube n) : sum n (fun k => if j = i then
      coeff n f i * (if lower n i k then coeff n f k else 0) else 0) =
      if j = i then coeff n f i * subSum n (coeff n f) i else 0 := by
    by_cases h : j = i <;> simp [h,subSum,sum_zero,sum_mul_left]
  simp only [lp,sum_spike]
  rw [sum_mul_right]
  have sw := sum_swap n n (fun j k => offPair n (coeff n f) i k j)
  rw [sw]
  let L := subSum n (coeff n f) i
  let R := sum n (fun j => sum n (fun k => offPair n (coeff n f) i j k))
  let z := coeff n f i
  change z*z + z*L + L*z + R + R = z*(2*L+z)+2*R
  rw [Int.mul_add,show z*(2*L) = 2*(z*L) by ac_rfl, Int.mul_comm L z]
  omega

private theorem square_cross_dvd (n : Nat) (c : Cube n → Int) (i : Cube n)
    (h : ∀ j, 0 < rank n j → rank n j < rank n i → (2 : Int)^rank n j ∣ c j) :
    (2 : Int)^(rank n i+1) ∣ 2 * sum n (fun j => sum n (fun k => offPair n c i j k)) := by
  rw [Int.pow_succ,Int.mul_comm ((2 : Int)^rank n i) 2]
  apply (Int.mul_dvd_mul_iff_left (a := (2 : Int)) (by decide)).mpr
  apply sum_dvd
  intro j
  apply sum_dvd
  intro k
  unfold offPair
  split
  · rename_i hp
    obtain ⟨hj,hk,hu,_⟩ := hp
    have hj' := rank_union_eq_left n j k
    have hk' := rank_union_eq_left n k j
    rw [hu] at hj'
    rw [union_comm n k j,hu] at hk'
    have hjr : rank n j < rank n i := by
      by_cases hz : rank n j = rank n i
      · exact False.elim (hj (hj'.2 hz))
      · omega
    have hkr : rank n k < rank n i := by
      by_cases hz : rank n k = rank n i
      · exact False.elim (hk (hk'.2 hz))
      · omega
    have hjpos : 0 < rank n j := by
      by_cases hz : rank n j = 0
      · have := (rank_zero n j).mp hz
        subst j
        rw [union_comm,union_zero] at hu
        exact False.elim (hk hu)
      · omega
    have hkpos : 0 < rank n k := by
      by_cases hz : rank n k = 0
      · have := (rank_zero n k).mp hz
        subst k
        rw [union_zero] at hu
        exact False.elim (hj hu)
      · omega
    have hd := dvd_mul_both (h j hjpos hjr) (h k hkpos hkr)
    rw [← pow_add_int] at hd
    have hr := rank_union_le n j k
    rw [hu] at hr
    exact Int.dvd_trans (twoPow_dvd_mono hr) hd
  · exact Int.dvd_zero _

private theorem coeff_at_zero (n : Nat) (f : Cube n → Int) :
    coeff n f (zero n) = f (zero n) := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih _

private theorem coeff_mod_four (n : Nat) (f g : Cube n → Int) (i : Cube n)
    (h : ∀ x, f x % 4 = g x % 4) : coeff n f i % 4 = coeff n g i % 4 := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    obtain ⟨b,I⟩ := i
    cases b
    · exact ih _ _ _ (fun x => h (false,x))
    · apply ih
      intro x
      have h1 := h (true,x)
      have h0 := h (false,x)
      omega

private theorem mon_at_zero (n : Nat) (i : Cube n) :
    mon n i (zero n) = if rank n i = 0 then 1 else 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨b,I⟩ := i
    cases b <;> simp [mon,zero,rank,ih] <;> omega

private theorem sum_mon_even (n : Nat) (i : Cube n) (hi : rank n i < n) :
    sum n (mon n i) % 2 = 0 := by
  induction n with
  | zero => simp [rank] at hi
  | succ n ih =>
    obtain ⟨b,I⟩ := i
    cases b
    · change (sum n (fun x => 1*mon n I x)+sum n (fun x => 1*mon n I x))%2=0
      simp only [Int.one_mul]
      change (sum n (mon n I)+sum n (mon n I))%2=0
      omega
    · change (sum n (fun x => 0*mon n I x)+sum n (fun x => 1*mon n I x))%2=0
      have hl : rank n I < n := by
        change 1+rank n I < n+1 at hi
        omega
      simpa only [Int.zero_mul,sum_zero,Int.zero_add,Int.one_mul] using ih I hl

private theorem mon_top (n : Nat) (v : Cube n) :
    mon n (ones n) v = if v = ones n then 1 else 0 := by
  induction n with
  | zero => cases v; rfl
  | succ n ih =>
    obtain ⟨b,v⟩ := v
    cases b
    · change 0 * mon n (ones n) v = if (false,v)=(true,ones n) then 1 else 0
      simp
    · change 1 * mon n (ones n) v = if (true,v)=(true,ones n) then 1 else 0
      simpa using ih v

private theorem neg_two_pow (n : Nat) :
    (-2 : Int)^n = (2 : Int)^n * (-1 : Int)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Int.pow_succ,Int.pow_succ,Int.pow_succ,ih]
    rw [show (-2 : Int) = 2*(-1) by decide]
    ac_rfl

private theorem neg_one_pow_odd (n : Nat) : ((-1 : Int)^n)%2 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Int.pow_succ,Int.mul_emod,ih]; decide

private theorem coeff_walsh (n : Nat) (e : Cube n → Int) (i : Cube n) :
    coeff n (walsh n e) i = (-2 : Int)^rank n i * sum n (fun a => e a*mon n i a) := by
  unfold walsh
  rw [coeff_sum,← sum_mul_left]
  congr
  funext a
  have hh : (fun v => e a*char n v a) = (fun v => e a*char n a v) :=
    funext (fun v => by rw [char_symmetric n v a])
  rw [hh,coeff_mul_left,coeff_char]
  ac_rfl

private theorem proper_walsh_coeff (n : Nat) (e : Cube n → Int)
    (he : ∀ a, a ≠ zero n → e a = 1 ∨ e a = -1)
    (i : Cube n) (hpos : rank n i > 0) (hlt : rank n i < n) :
    (2 : Int)^(rank n i+1) ∣ coeff n (walsh n e) i := by
  have h (a : Cube n) : (e a * mon n i a)%2 = (mon n i a)%2 := by
    by_cases hz : a = zero n
    · subst a
      rw [mon_at_zero,if_neg (by omega),Int.mul_zero]
    · have heodd : e a % 2 = 1 := by
        rcases he a hz with ht|ht <;> rw [ht] <;> decide
      rw [Int.mul_emod,heodd,Int.one_mul]
      omega
  have hf := (sum_mod_two n _ _ h).trans (sum_mon_even n i hlt)
  obtain ⟨b,hb⟩ := Int.dvd_iff_emod_eq_zero.mpr hf
  rw [coeff_walsh,hb,neg_two_pow,Int.pow_succ]
  refine ⟨(-1 : Int)^rank n i*b,?_⟩
  ac_rfl

private theorem top_walsh_coeff (n : Nat) (e : Cube n → Int) :
    coeff n (walsh n e) (ones n) = (2 : Int)^n*((-1 : Int)^n*e (ones n)) := by
  rw [coeff_walsh,(rank_top n (ones n)).2.mpr rfl,neg_two_pow]
  have he (a : Cube n) : e a*mon n (ones n) a = if a=ones n then e (ones n) else 0 := by
    rw [mon_top]; split <;> simp_all
  simp only [he,sum_spike,Int.mul_assoc]

private def cert_of_spectrum {n : Nat} {w e : Cube n → Int}
    (hw : ∀ v, w v%4=1) (he : ∀ a, a ≠ zero n → e a=1 ∨ e a= -1)
    (hwe : ∀ v, w v*w v = walsh n e v) :
    SecondOrderBentCore.SquareCertificate (Cube n) n := by
  let c := coeff n w
  refine {
    rank := rank n
    c := c
    d := coeff n (walsh n e)
    u := subSum n c
    cross := fun i => 2*sum n (fun j => sum n (fun k => offPair n c i j k))
    c4 := ?_
    uOdd := ?_
    crossDvd := fun i h => square_cross_dvd n c i h
    square_eq := ?_
    dProper := fun i hp hl => proper_walsh_coeff n e he i hp hl }
  · intro i hi
    apply Int.dvd_iff_emod_eq_zero.mpr
    have ht := coeff_mod_four n w (fun _ => 1) i (by simpa using hw)
    rw [coeff_const,if_neg (fun Hz => by have := (rank_zero n i).mpr Hz; omega)] at ht
    exact ht
  · intro i hi
    unfold subSum
    have hz : i ≠ zero n := by intro h; have := (rank_zero n i).mpr h; omega
    have ht (j : Cube n) : (if lower n i j then c j else 0)%2 =
        (if j = zero n then 1 else 0)%2 := by
      by_cases hj : j = zero n
      · subst j
        have hl : lower n i (zero n) := ⟨union_zero _ _,Ne.symm hz⟩
        simp only [hl,if_true,c,coeff_at_zero]
        have := hw (zero n)
        omega
      · rw [if_neg hj]
        by_cases hl : lower n i j
        · rw [if_pos hl]
          have ht := coeff_mod_four n w (fun _ => 1) j (by simpa using hw)
          rw [coeff_const,if_neg hj] at ht
          change coeff n w j % 2 = _
          omega
        · rw [if_neg hl]
    rw [sum_mod_two n _ _ ht,sum_spike]
    decide
  · intro i _
    rw [show walsh n e = (fun v => w v*w v) from funext (fun v => (hwe v).symm)]
    exact square_eq_coeff n w i

private theorem top_inverse_coeff {n k : Nat} {w s : Cube n → Int} (hk : k ≤ n)
    (hw : ∀ v, walsh n s v = (2 : Int)^k*w v) :
    coeff n w (ones n) = (2 : Int)^(n-k)*((-1 : Int)^n * s (ones n)) := by
  rw [coeff_top]
  have H := walsh_inversion n s (ones n)
  have hwf := funext hw
  rw [hwf] at H
  unfold walsh at H
  simp only [Int.mul_assoc,sum_mul_left] at H
  change (2 : Int)^k * walsh n w (ones n) = _ at H
  rw [show (2 : Int)^n=(2 : Int)^k*(2 : Int)^(n-k) by
      rw [← pow_add_int]; congr 1; omega,Int.mul_assoc] at H
  have Hw := Int.eq_of_mul_eq_mul_left
    (Int.ne_of_gt (Int.pow_pos (m := k) (by decide : (0 : Int)<2))) H
  rw [Hw]
  ac_rfl

/-- Conjecture 2 of Carlet–Feukoua / CAR-13.3.18: a binary cube of dimension
at least three with all independent second derivatives balanced has dimension
three. The proof is symbolic and does not enumerate truth tables. -/
theorem second_order_balanced_dimension {n : Nat} {s : Cube n → Int}
    (hn : n ≥ 3) (h : SecondOrderBalanced n s) : n = 3 := by
  obtain ⟨k,hkp,hnk,p,hp,b,w,hw,ht⟩ := signed_normalization h hn
  have hp2 : p*p=1 := by rcases hp with hp|hp <;> rw [hp] <;> decide
  have hh := balanced_shift_sign h b p hp2
  obtain ⟨e,he,hwe⟩ := square_spectrum hh (by omega) ht
  let i := ones n
  have hi : rank n i = n := (rank_top n i).2.mpr rfl
  have hiz : i ≠ zero n := by
    intro hz
    have zz := (rank_zero n i).mpr hz
    omega
  let S := cert_of_spectrum hw he hwe
  have topS := top_walsh_coeff n e
  have topW := top_inverse_coeff (by omega : k ≤ n) ht
  have heOdd : e i % 2 = 1 := by rcases he i hiz with hh|hh <;> rw [hh] <;> decide
  have hsign := hh.1 i
  have hsOdd : (p*s (add n b i))%2 = 1 := by
    have heq := eq_or_neg_of_equal_square _ 1
      (hsign.trans (by decide : (1:Int)=1*1))
    change ((fun x => p*s (add n b x)) i)%2 = 1
    rcases heq with heq|heq <;> rw [heq] <;> decide
  have ho (x : Int) (hx : x%2=1) : (((-1 : Int)^n)*x)%2=1 := by
    rw [Int.mul_emod,neg_one_pow_odd,hx]; decide
  exact SecondOrderBentCore.dimension_from_coefficients S i hi hkp hnk
      ((-1 : Int)^n*e i) ((-1 : Int)^n*(p*s (add n b i)))
      (ho _ heOdd) (ho _ hsOdd) topS topW

#print axioms second_order_balanced_dimension
#print axioms coeff_mul
#print axioms coeff_top

end CryptoOpenProblems.SecondOrderBentWalsh

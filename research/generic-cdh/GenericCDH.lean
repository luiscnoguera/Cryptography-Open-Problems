import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Finset.Union
import Mathlib.Tactic.Ring

/-! Counting the exceptional transcripts of classical generic Diffie–Hellman.
The random-encoding coupling is described separately in the accompanying README. -/

open Finset
namespace GenericCDH

structure Aff (F : Type*) where
  c : F
  u : F
  v : F
deriving DecidableEq

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

def Aff.eval (f : Aff F) (x : F × F) : F := f.c + f.u * x.1 + f.v * x.2

/-- Group-only expressions reduce to three scalar coefficients. -/
inductive Expr
  | generator | first | second
  | add (l r : Expr)
  | sub (l r : Expr)

def Expr.eval (x : F × F) : Expr → F
  | .generator => 1
  | .first => x.1
  | .second => x.2
  | .add l r => l.eval x + r.eval x
  | .sub l r => l.eval x - r.eval x

def Expr.normalForm : Expr → Aff F
  | .generator => ⟨1, 0, 0⟩
  | .first => ⟨0, 1, 0⟩
  | .second => ⟨0, 0, 1⟩
  | .add l r =>
    let a : Aff F := l.normalForm
    let b : Aff F := r.normalForm
    ⟨a.c + b.c, a.u + b.u, a.v + b.v⟩
  | .sub l r =>
    let a : Aff F := l.normalForm
    let b : Aff F := r.normalForm
    ⟨a.c - b.c, a.u - b.u, a.v - b.v⟩

omit [Fintype F] [DecidableEq F] in
theorem normalForm_correct (e : Expr) (x : F × F) :
    (e.normalForm : Aff F).eval x = e.eval x := by
  induction e with
  | generator => simp [Expr.normalForm, Expr.eval, Aff.eval]
  | first => simp [Expr.normalForm, Expr.eval, Aff.eval]
  | second => simp [Expr.normalForm, Expr.eval, Aff.eval]
  | add l r hl hr =>
      simp only [Expr.normalForm, Expr.eval, ← hl, ← hr, Aff.eval]
      ring
  | sub l r hl hr =>
      simp only [Expr.normalForm, Expr.eval, ← hl, ← hr, Aff.eval]
      ring

/-- An affine equation with a nonzero coefficient or constant has at most |F| zeros. -/
theorem affine_zero_bound (c u v : F) (h : c ≠ 0 ∨ u ≠ 0 ∨ v ≠ 0) :
    (univ.filter fun x : F × F => c + u * x.1 + v * x.2 = 0).card ≤ Fintype.card F := by
  by_cases hv : v = 0
  · by_cases hu : u = 0
    · have hc : c ≠ 0 := h.resolve_right (by simp [hu, hv])
      simp [hu, hv, hc]
    · let graph := univ.image (fun b : F => (-c / u, b))
      calc
        _ ≤ graph.card := card_le_card (by
          rintro ⟨a,b⟩ hm
          have he := (mem_filter.mp hm).2
          simp only [hv, zero_mul, add_zero] at he
          have ha : a = -c / u := (eq_div_iff hu).2 (by
            calc a * u = (c + u * a) - c := by ring
                 _ = -c := by rw [he]; simp)
          exact mem_image.mpr ⟨b, mem_univ _, by simp [ha]⟩)
        _ ≤ Fintype.card F := card_image_le
  · let graph := univ.image (fun a : F => (a, -(c + u*a) / v))
    calc
      _ ≤ graph.card := card_le_card (by
        rintro ⟨a,b⟩ hm
        have he := (mem_filter.mp hm).2
        have hb : b = -(c + u*a) / v := (eq_div_iff hv).2 (by
          calc b * v = (c + u * a + v * b) - (c + u * a) := by ring
               _ = -(c + u*a) := by rw [he]; simp)
        exact mem_image.mpr ⟨a, mem_univ _, by simp [hb]⟩)
      _ ≤ Fintype.card F := card_image_le

/-- Two distinct formal expressions coincide at no more than |F| inputs. -/
theorem collision_bound (f g : Aff F) (hne : f ≠ g) :
    (univ.filter fun x => f.eval x = g.eval x).card ≤ Fintype.card F := by
  have h : f.c - g.c ≠ 0 ∨ f.u - g.u ≠ 0 ∨ f.v - g.v ≠ 0 := by
    by_contra hn
    push_neg at hn
    apply hne
    cases f
    cases g
    simp_all [sub_eq_zero]
  refine le_trans (card_le_card ?_) (affine_zero_bound _ _ _ h)
  intro x hx
  refine mem_filter.mpr ⟨mem_univ _, ?_⟩
  have he := sub_eq_zero.mpr (mem_filter.mp hx).2
  unfold Aff.eval at he
  calc
    _ = (f.c + f.u * x.1 + f.v * x.2) - (g.c + g.u * x.1 + g.v * x.2) := by ring
    _ = 0 := he

/-- The affine guess agrees with the mixed term at no more than 2|F| - 1 inputs. -/
theorem mixed_bound (f : Aff F) :
    (univ.filter fun x => f.eval x = x.1 * x.2).card ≤ 2 * Fintype.card F - 1 := by
  let vert := univ.image (fun b : F => (f.v, b))
  let graph := (univ.erase f.v).image (fun a : F => (a, (f.c + f.u*a) / (a-f.v)))
  have hv : vert.card ≤ Fintype.card F := card_image_le
  have hg : graph.card ≤ Fintype.card F - 1 := by
    refine le_trans card_image_le ?_
    rw [card_erase_of_mem (mem_univ f.v), card_univ]
  calc
    _ ≤ (vert ∪ graph).card := card_le_card (by
      rintro ⟨a,b⟩ hx
      by_cases ha : a = f.v
      · exact mem_union_left _ (mem_image.mpr ⟨b, mem_univ _, by simp [ha]⟩)
      · have he : f.c + f.u * a + f.v * b = a * b := (mem_filter.mp hx).2
        have hb : b = (f.c + f.u*a) / (a-f.v) := (eq_div_iff (sub_ne_zero.mpr ha)).2 (by
          calc b * (a - f.v) = a*b - f.v*b := by ring
               _ = (f.c + f.u*a + f.v*b) - f.v*b := by rw [he]
               _ = f.c + f.u*a := by ring)
        exact mem_union_right _ (mem_image.mpr ⟨a, mem_erase.mpr ⟨ha,mem_univ _⟩, by simp [hb]⟩))
    _ ≤ vert.card + graph.card := card_union_le _ _
    _ ≤ _ := by rw [two_mul]; omega

/-- A fixed symbolic trace, with repeated expressions allowed.
The chosen pair set is typically all index pairs i < j with different expressions. -/
theorem transcript_bound {m : ℕ} (trace : Fin m → Aff F)
    (pairs : Finset (Fin m × Fin m))
    (hp : ∀ ij ∈ pairs, trace ij.1 ≠ trace ij.2) (out : Aff F) :
    ((pairs.biUnion fun ij => univ.filter fun x => (trace ij.1).eval x = (trace ij.2).eval x) ∪
      (univ.filter fun x => out.eval x = x.1 * x.2)).card ≤
        pairs.card * Fintype.card F + (2 * Fintype.card F - 1) := by
  refine le_trans (card_union_le _ _) ?_
  refine Nat.add_le_add (le_trans card_biUnion_le ?_) (mixed_bound out)
  calc
    _ ≤ ∑ ij ∈ pairs, Fintype.card F := sum_le_sum fun ij hi => collision_bound _ _ (hp ij hi)
    _ = _ := by simp

end GenericCDH

#print axioms GenericCDH.normalForm_correct
#print axioms GenericCDH.transcript_bound

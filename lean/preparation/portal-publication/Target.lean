import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Digits.Defs

def israelReverse (m : ℕ) : ℕ :=
  Nat.ofDigits 10 (Nat.digits 10 m).reverse

open scoped Classical

noncomputable def israelAddends (n : ℕ) : List ℕ :=
  (List.range n).filter (fun p => decide (p.Prime ∧
    ∃ r : ℕ, r.Prime ∧ p + israelReverse r = n))

noncomputable def israelTest (n : ℕ) : List ℕ :=
  (List.range n).filter (fun p => decide (p.Prime ∧
    (n - p) % 10 ≠ 0 ∧ (israelReverse (n - p)).Prime))

def israelPrinted : List ℕ :=
  [0,0,0,1,2,1,2,2,2,3,0,2,2,3,2,5,1,5,4,4,3,4,1,5,2,3,2,3,1,4,2,2,4,6,
   2,6,4,3,5,6,2,6,4,5,6,4,2,7,3,5,4,3,2,7,4,3,4,4,1,5,4,2,4,5,1,5,2,3,
   4,3,1,5,4,6,7,7,3,10,4,4,7,5,2,9,5,5,5,4,2,8,4,5,6,6,4,8,5,5,7]

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 0 < n → israelAddends n = israelTest n) ∧
  israelPrinted.length = 99 ∧
  (∀ i : Fin israelPrinted.length,
    israelPrinted.get i = (israelAddends (i.val + 1)).length) ∧
  israelAddends 22 = [5, 11, 17, 19]

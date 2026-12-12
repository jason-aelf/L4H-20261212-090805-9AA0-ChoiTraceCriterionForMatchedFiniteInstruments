import Mathlib

open scoped BigOperators Matrix

structure MatchedFiniteKrausInstrument (I O : Type*) [Fintype I] [DecidableEq I] [Fintype O] where
  outcomes : ℕ
  hidden : ℕ
  kraus : Fin outcomes → Fin hidden → Matrix O I ℂ
  normalized : (∑ a, ∑ m, (kraus a m)ᴴ * kraus a m) = 1

def matchedFiniteBranch {I O H : Type*} [Fintype I] [Fintype H]
    (K : H → Matrix O I ℂ) (X : Matrix I I ℂ) : Matrix O O ℂ :=
  ∑ m, K m * X * (K m)ᴴ

def matchedFiniteChoi {A B H : Type*} [Fintype H]
    (K : H → Matrix B A ℂ) : Matrix (B × A) (B × A) ℂ :=
  ∑ m, Matrix.vecMulVec (fun p : B × A => K m p.1 p.2)
    (fun q : B × A => star (K m q.1 q.2))

universe u

def wishpool_target_prop : Prop :=
  ∀ {I O A B I' O' : Type u}
    [Fintype I] [Fintype O] [Fintype A] [Fintype B] [Fintype I'] [Fintype O']
    [DecidableEq I] [DecidableEq A] [DecidableEq I'] [DecidableEq B]
    (J : MatchedFiniteKrausInstrument I O) (U : Matrix I A ℂ)
    (V : Fin J.outcomes → Matrix O B ℂ)
    (J' : MatchedFiniteKrausInstrument I' O') (U' : Matrix I' A ℂ)
    (V' : Fin J'.outcomes → Matrix O' B ℂ)
    (e : Fin J.outcomes ≃ Fin J'.outcomes),
    Uᴴ * U = 1 →
    (∀ a, (V a)ᴴ * V a = 1) →
    U'ᴴ * U' = 1 →
    (∀ b, (V' b)ᴴ * V' b = 1) →
    let C := fun a m => (V a)ᴴ * J.kraus a m * U
    let C' := fun b m => (V' b)ᴴ * J'.kraus b m * U'
    ((∀ a, matchedFiniteChoi (C a) = matchedFiniteChoi (C' (e a))) ∧
      (∑ a, (matchedFiniteChoi (C a)).trace) = (Fintype.card A : ℂ)) ↔
    ∃ (L : MatchedFiniteKrausInstrument A B) (f : Fin J.outcomes ≃ Fin L.outcomes),
      (∀ a (X : Matrix A A ℂ),
        matchedFiniteBranch (J.kraus a) (U * X * Uᴴ) =
          V a * matchedFiniteBranch (L.kraus (f a)) X * (V a)ᴴ ∧
        matchedFiniteBranch (J'.kraus (e a)) (U' * X * U'ᴴ) =
          V' (e a) * matchedFiniteBranch (L.kraus (f a)) X * (V' (e a))ᴴ) ∧
      (∀ (L' : MatchedFiniteKrausInstrument A B) (f' : Fin J.outcomes ≃ Fin L'.outcomes),
        (∀ a (X : Matrix A A ℂ), matchedFiniteBranch (J.kraus a) (U * X * Uᴴ) =
          V a * matchedFiniteBranch (L'.kraus (f' a)) X * (V a)ᴴ) →
        ∀ a (X : Matrix A A ℂ),
          matchedFiniteBranch (L'.kraus (f' a)) X = matchedFiniteBranch (L.kraus (f a)) X)

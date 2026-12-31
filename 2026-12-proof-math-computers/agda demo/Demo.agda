module demo where

------------------------------------------------------------------------
-- 1. Curry--Howard in Action (Propositional Logic as Types)
------------------------------------------------------------------------

-- A → B → A  (const)
const : {A B : Set} → A → B → A
const a b = a

-- (A → B) → (B → C) → (A → C)  (trans / function composition)
trans : {A B C : Set} → (A → B) → (B → C) → (A → C)
trans f g a = g (f a)


------------------------------------------------------------------------
-- 2. Dependent Types & Induction (ℕ, +, Martin-Löf Equality)
------------------------------------------------------------------------

-- Natural numbers
data ℕ : Set where
  zero : ℕ
  suc  : ℕ → ℕ

-- Example using `const` on natural numbers
myTest : ℕ
myTest = const (suc zero) zero

-- Recursive addition 
_+_ : ℕ → ℕ → ℕ
zero  + n = n
suc m + n = suc (m + n)

-- Martin-Löf identity type
data _≡_ {A : Set} : A → A → Set where
  refl : {x : A} → x ≡ x

-- Congruence and symmetry
cong : {A B : Set} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
cong f refl = refl

sym : {A : Set} {x y : A} → x ≡ y → y ≡ x
sym refl = refl

-- (a) Definitional equality: zero + n reduces directly to n
zero-+-left : (n : ℕ) → (zero + n) ≡ n
zero-+-left n = refl

-- (b) Inductive proof via pattern matching
+-zero-right : (n : ℕ) → (n + zero) ≡ n
+-zero-right zero    = refl
+-zero-right (suc n) = cong suc (+-zero-right n)

-- (c) Alternative: Functional induction principle (eliminator)
ℕ-ind : (P : ℕ → Set)
      → P zero
      → ((n : ℕ) → P n → P (suc n))
      → (n : ℕ) → P n
ℕ-ind P base step zero    = base
ℕ-ind P base step (suc n) = step n (ℕ-ind P base step n)

+-zero-right' : (n : ℕ) → (n + zero) ≡ n
+-zero-right' = ℕ-ind (λ k → (k + zero) ≡ k)
                      refl
                      (λ k ih → cong suc ih)


------------------------------------------------------------------------
-- 3. Catching Cheating (Termination & Coverage Checkers)
------------------------------------------------------------------------

-- Empty type (False / ⊥)
data ⊥ : Set where

-- Negation in constructive logic
¬_ : Set → Set
¬ A = A → ⊥

-- Uncomment to demonstrate Termination Checker failure:
-- loop : ⊥
-- loop = loop

-- Uncomment to demonstrate Coverage Checker failure:
-- bad-proof : (n : ℕ) → (n + zero) ≡ n
-- bad-proof zero = refl


------------------------------------------------------------------------
-- 4. Constructive Formalization of Cantor's Theorem!
------------------------------------------------------------------------

data Bool : Set where
  true  : Bool
  false : Bool

not : Bool → Bool
not true  = false
not false = true

no-fixpoint : (b : Bool) → not b ≡ b → ⊥
no-fixpoint true  ()
no-fixpoint false ()

-- Dependent pair type (Σ / existential quantifier)
data Σ (A : Set) (B : A → Set) : Set where
  _,_ : (x : A) → B x → Σ A B

-- Cantor's Theorem: There is no surjection f : A → (A → Bool)
cantor : {A : Set} (f : A → (A → Bool))
       → (∀ (P : A → Bool) → Σ A (λ a → ∀ x → f a x ≡ P x))
       → ⊥
cantor f surj with surj (λ x → not (f x x))
... | (a , eq) = no-fixpoint (f a a) (sym (eq a))
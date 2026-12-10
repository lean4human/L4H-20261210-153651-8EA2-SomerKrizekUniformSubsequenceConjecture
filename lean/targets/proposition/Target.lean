import Mathlib

/-- The paper orders coefficients from the newest preceding term to the oldest. -/
def SomerKrizekUniformSubsequence.paperRecurrence {k : Nat} (a : Fin k -> Int) : LinearRecurrence Int where
  order := k
  coeffs i := a i.rev

/-- Exact least positive period after reduction modulo `modulus`. -/
def SomerKrizekUniformSubsequence.IsLeastPositivePeriodMod (modulus : Nat) (w : Nat -> Int) (period : Nat) : Prop :=
  0 < period /\
    Function.Periodic (fun n => (w n : ZMod modulus)) period /\
    forall t, 0 < t -> Function.Periodic (fun n => (w n : ZMod modulus)) t -> period <= t

/-- Every residue occurs `copies` times in the indicated full period. -/
def SomerKrizekUniformSubsequence.UniformCounts (modulus copies : Nat) (w : Nat -> Int) : Prop :=
  forall residue : Fin modulus,
    ((Finset.range (modulus * copies)).filter fun n =>
      (w n : ZMod modulus) = ((residue : Nat) : ZMod modulus)).card = copies

/-- Every residue occurs `copies` times in the prescribed arithmetic subsequence. -/
def SomerKrizekUniformSubsequence.UniformSubsequenceCounts (modulus copies step start : Nat) (w : Nat -> Int) : Prop :=
  forall residue : Fin modulus,
    ((Finset.range (modulus * copies)).filter fun n =>
      (w (start + n * step) : ZMod modulus) = ((residue : Nat) : ZMod modulus)).card = copies

/-- Somer and Krizek's Conjecture 4.2, with all source quantifiers explicit. -/
def wishpool_target_prop : Prop :=
  forall (k : Nat) (hk : 2 <= k) (a : Fin k -> Int) (w : Nat -> Int),
    (SomerKrizekUniformSubsequence.paperRecurrence a).IsSolution w ->
    forall (p e E : Nat),
      Nat.Prime p ->
      1 <= e ->
      0 < E ->
      Int.gcd (a ⟨k - 1, by omega⟩) p = 1 ->
      SomerKrizekUniformSubsequence.IsLeastPositivePeriodMod (p ^ e) w (p ^ e * E) ->
      SomerKrizekUniformSubsequence.UniformCounts (p ^ e) E w ->
      forall (g : Nat), 0 < g -> Nat.Coprime g p -> forall (s : Nat),
        let r := E / Nat.gcd g E
        SomerKrizekUniformSubsequence.UniformSubsequenceCounts (p ^ e) r g s w

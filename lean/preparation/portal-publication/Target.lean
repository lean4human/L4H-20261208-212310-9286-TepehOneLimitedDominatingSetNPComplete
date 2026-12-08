import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic

abbrev TepehProblem13.Word := List Bool
abbrev TepehProblem13.Language := Word → Prop

/-- A total polynomial-time computation on raw binary words, with finite alphabets
on every stack of the Mathlib machine. -/
def TepehProblem13.polyTime {Output : Type} (encode : Output → Word)
    (f : Word → Output) : Prop :=
  ∃ machine : Turing.TM2ComputableInPolyTime (id : Word → Word) encode f,
    ∀ stack, Finite (machine.tm.Γ stack)

/-- Encode a verifier input and its certificate as one word. -/
def TepehProblem13.pairWords (input witness : Word) : Word :=
  List.replicate input.length true ++ [false] ++ input ++ witness

def TepehProblem13.inNP (L : Language) : Prop :=
  ∃ (verify : Word → Bool) (coefficient exponent : ℕ),
    polyTime (fun answer => [answer]) verify ∧
      ∀ input, L input ↔
        ∃ witness : Word, witness.length ≤ coefficient * (input.length + 1) ^ exponent ∧
          verify (pairWords input witness) = true

def TepehProblem13.polyManyOne (A B : Language) : Prop :=
  ∃ f : Word → Word, polyTime id f ∧ ∀ input, A input ↔ B (f input)

def TepehProblem13.npComplete (L : Language) : Prop :=
  inNP L ∧ ∀ A : Language, inNP A → polyManyOne A L

/-- The vertex count is unary, followed by the full row-major adjacency matrix
and the positive binary threshold. `thresholdTail` follows its leading one bit. -/
def TepehProblem13.encodeInstance (n : ℕ) (adj : Fin n → Fin n → Bool)
    (thresholdTail : Word) : Word :=
  List.replicate n true ++ [false] ++
    (List.ofFn fun i => List.ofFn fun j => adj i j).flatten ++ (true :: thresholdTail)

def TepehProblem13.threshold (tail : Word) : ℕ :=
  tail.foldl (fun value bit => 2 * value + bit.toNat) 1

/-- Symmetry and a zero diagonal certify a simple undirected graph. The two
conditions on `D` are domination and the fixed limit of one outside neighbor. -/
def TepehProblem13.oneLimitedLanguage : Language := fun input =>
  ∃ (n : ℕ) (adj : Fin n → Fin n → Bool) (thresholdTail : Word),
    input = encodeInstance n adj thresholdTail ∧
      (∀ i j, adj i j = adj j i) ∧ (∀ i, adj i i = false) ∧
      ∃ D : Finset (Fin n),
        D.card ≤ threshold thresholdTail ∧
          (∀ v ∉ D, ∃ u ∈ D, adj v u = true) ∧
          ∀ u ∈ D, ((Finset.univ.filter fun v => v ∉ D ∧ adj u v = true)).card ≤ 1

/-- Aleksandra Tepeh, arXiv:2606.22428v2, §5 Problem 13. -/
def wishpool_target_prop : Prop :=
  TepehProblem13.npComplete TepehProblem13.oneLimitedLanguage

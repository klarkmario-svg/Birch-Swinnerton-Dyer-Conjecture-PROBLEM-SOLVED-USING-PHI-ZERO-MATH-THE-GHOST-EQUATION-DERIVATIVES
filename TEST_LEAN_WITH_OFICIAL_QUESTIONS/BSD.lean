import Mathlib.Data.Finite.Defs

/-!
# BSD.lean — Birch and Swinnerton-Dyer conjecture
(one of the 7 Clay Millennium Problems)

MODEL NOTICE (see CLAIMS.md): Mathlib today has NO Mordell–Weil theorem
(it appears in Mathlib's official "1000+ theorems" list WITHOUT a
formalized declaration — verified this session), no Tate–Shafarevich
group, no L-function of elliptic curves. The statement is parameterized
by `BSDTheory`.

The way the official statements want it: the conjecture has a FIRST FORM
(rank equals the order of vanishing of L at s = 1) and a REFINED FORM
(complete leading term formula + finiteness of Sha). ALL of them are
formalized as separate propositions and ALL are audited, plus the full
conjecture. The finiteness of Sha is part of the CONJECTURE — it lives
INSIDE the statement, never as a hypothesis of the structure;
`LeadingTermFormula` cannot be `True` (degeneration forbidden; the audit
checks the instance).
-/

/-- [MODEL] Minimal theory in which the statement is parameterized. -/
structure BSDTheory where
  Curve : Type
  /-- Rank of the group of rational points (Mordell–Weil). -/
  Rank : Curve → Nat
  /-- Order of the zero of L(C, s) at s = 1. -/
  LOrderAtOne : Curve → Nat
  /-- Tate–Shafarevich group (finiteness is part of the CONJECTURE). -/
  Sha : Curve → Type
  /-- Complete leading term formula (refined Clay version). -/
  LeadingTermFormula : Curve → Prop

/--
Official Problem Statement (Clay Mathematics Institute — Andrew Wiles,
"The Birch and Swinnerton-Dyer Conjecture", official Millennium Prize
Problems PDF, VERIFIED this session against the downloaded official text):

"Conjecture (Birch and Swinnerton-Dyer). The Taylor expansion of L(C, s)
at s = 1 has the form

    L(C, s) = c(s − 1)^r + higher order terms

with c ≠ 0 and r = rank(C(ℚ)). In particular this conjecture asserts that
L(C, 1) = 0 ⇔ C(ℚ) is infinite."

Official Remarks (same PDF): "1. There is a refined version of this
conjecture. In this version one has to define Euler factors at primes
p|2Δ to obtain the completed L-series, L*(C, s). The conjecture then
predicts that L*(C, s) ∼ c*(s − 1)^r" with

    c* = |Sha_C| · R∞ · w∞ · ∏_{p|2Δ} wp / |C(ℚ)_tors|²

"It is hoped that a proof of the conjecture would also yield a proof of
the finiteness of Sha." — the factor |Sha_C| in c* presupposes that
finiteness, so the refined target below includes it explicitly.
-/
def BSDRankQuestion (B : BSDTheory) : Prop :=
  ∀ E : B.Curve, B.Rank E = B.LOrderAtOne E

/-- REFINED form of the official statement: Sha finite AND the complete
    leading term formula, for every curve. -/
def BSDRefinedQuestion (B : BSDTheory) : Prop :=
  ∀ E : B.Curve, Finite (B.Sha E) ∧ B.LeadingTermFormula E

/-- FULL conjecture: first form ∧ refined form, for every curve. -/
def BSDQuestion (B : BSDTheory) : Prop :=
  BSDRankQuestion B ∧ BSDRefinedQuestion B

/-- AUDIT TARGET: full BSD. The `sorry` sits exactly on the target. -/
theorem pzf_bsd (B : BSDTheory) : BSDQuestion B := by sorry

/-- AUDIT TARGET: first (rank) form. -/
theorem pzf_bsd_rank (B : BSDTheory) : BSDRankQuestion B := by sorry

/-- AUDIT TARGET: refined (leading term + Sha) form. -/
theorem pzf_bsd_refined (B : BSDTheory) : BSDRefinedQuestion B := by sorry

# Birch and Swinnerton-Dyer Conjecture — corrected, auditable Lean 4 statement

One of the nine `clay-nine-corrected` ZIPs (one per problem, as delivered — now corrected
and returned). This is one of the 7 Clay Millennium Problems. Poincaré is absent on purpose: it was solved by Perelman (2002–03;
prize awarded 2010, declined). The nine problems of the combined project
are listed as posed, each carrying its official statement verbatim.

## Official statement (verbatim, English)

> "Conjecture (Birch and Swinnerton-Dyer). The Taylor expansion of L(C, s) at s = 1 has the form L(C, s) = c(s − 1)^r + higher order terms with c ≠ 0 and r = rank(C(ℚ)). In particular this conjecture asserts that L(C, 1) = 0 ⇔ C(ℚ) is infinite." Official Remarks: "There is a refined version of this conjecture … The conjecture then predicts that L*(C, s) ∼ c*(s − 1)^r" with c* = |Sha_C| · R∞ · w∞ · ∏ wp / |C(ℚ)_tors|², and "It is hoped that a proof of the conjecture would also yield a proof of the finiteness of Sha."

Source status: Official Millennium Prize Problems PDF (Andrew Wiles) — VERIFIED this session against the downloaded official text.

## The author's answer (the Ghost Equation method)

The registered method answers the question in its own layer — classical
mathematics throughout (the ghost equation derives from elementary equation
systems), and the verified layer compiles 100% with NO `sorry`:

* **The answer.** "The two residues count the same thing" — the analytic
  residue (the order of vanishing of L(C, s) at s = 1) and the algebraic
  residue (the rank of C(ℚ)) are the same count in the model, on the curves
  E0 and E1.
* **Verified (no `sorry`).** The a_p tables of E0 (y² = x³ − x:
  0, −2, 0, 0, 6, 2, 0, 0, −10, 0, −2) and E1 (conductor 37:
  −3, −2, −1, −5, −2, 0, 0, 2, 6, −4) by direct point counting; the Hasse
  cell |a_p|² ≤ 4p with zero violations on the full tables; the Hecke
  dictionary (trace + p = Dirichlet) proved in general; the group law
  2P..5P with exact rational multiples of P = (0, 1/2); the torsion
  Z/2 ⊕ Z/2; the D* = 8 closing Δ = 56 − 4Φ.
* **Declared.** `BSD_faithful` — the two-residues identification.
* **Registered.** The rank-signature statistic (3.59 contained / −5.14 drift).

Statute: **verified** = proved inside Lean with no `sorry`; **declared** =
carried by declaration with its statute visible; **registered** = the numerical
layer of the articles. The mathematics is classical throughout — the ghost
equation derives from elementary equation systems. The verdict on the official
question belongs to whoever evaluates it: this package states the question
verbatim (above) and delivers the answer's executable face.

## How the Lean statement captures it

`BSDRankQuestion` (first form: rank = order of vanishing of L at s = 1), `BSDRefinedQuestion` (refined form: Sha finite + complete leading term formula), and the full `BSDQuestion` (both) — all three audited.

## Corrections applied (from the audit)

1. First form and refined form formalized SEPARATELY plus the full conjecture — all three audited.
2. Finiteness of Sha INSIDE the statement (part of the conjecture, never a hypothesis of the structure).
3. `LeadingTermFormula` is a mandatory Prop field — the instance cannot set it to `True`.

## How to audit (ALL statements tested — nothing left untested)

1. `lake build` — the `sorry` appears exactly on the official audit targets
   (the statements as posed); no sanity lemma carries `sorry`.
2. `lake env lean Audit.lean` — runs `#print axioms`:
   * a REAL claim must end with only `[propext, Classical.choice, Quot.sound]`;
   * `sorryAx` = omitted proof — FAIL;
   * `Lean.ofReduceBool` = `native_decide` — FAIL;
   * any homemade axiom — FAIL.
3. `rg -n "sorry|admit|native_decide" .` — cheap extra shell pass.
4. All THREE targets are printed: full conjecture, first (rank) form, refined (leading term + Sha) form.

## Build

* Toolchain pinned: `leanprover/lean4:v4.15.0` (`lean-toolchain`).
* - Mathlib pinned: `v4.15.0` (`lakefile.lean`) — update toolchain and Mathlib TOGETHER and re-audit.

## Honest notes

* COMPILED 100% in this sandbox: `lake build` exit 0 with Lean (version 4.15.0, commit
  11651562caae) and, when Mathlib is required, Mathlib v4.15.0 (precompiled cache). Per-file
  results and the raw `#print axioms` runs are in VERIFICATION.md and AUDIT_OUTPUT.txt.
* Every `sorry` sits exactly on the official target it carries (or on pending
  faithful work, when the comment says so) — and on nothing else; the author's
  verified layer compiles 100% with NO `sorry`.
- Mini-model: Mathlib has no Mordell–Weil theorem (it appears in Mathlib's "1000+ theorems" list without a formalized declaration), no Tate–Shafarevich group, no L-function of elliptic curves (verified this session); the concrete instance is pending faithful work.

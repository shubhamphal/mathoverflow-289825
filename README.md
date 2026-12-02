# Obstructions to Lifting Flat Modules Over Ring Quotients (MathOverflow 289825)

Self-contained, universe-polymorphic Lean 4 disproof of [MathOverflow question 289825](https://mathoverflow.net/questions/289825) (*"Lifting flat modules over ring quotients"*, posed by `Fred.Fred`, January 2018), accompanied by a standalone AMS LaTeX exposition in `paper/mathoverflow_289825.tex` (`paper/mathoverflow_289825.pdf`).

## Main Results

Let $A$ be a commutative ring, $R = A[x]/(x^3)$, and $I = (x^2) \triangleleft R$, so $I^2 = 0$ and $R/I \cong A[x]/(x^2)$ with dual generator $\bar{x} = x \bmod I$.

1. **Exact truncated-polynomial flat-lifting criterion** (`Mathoverflow289825.syzygyQuotModule_flat`, `Mathoverflow289825.retraction_of_flat_lift`, `Mathoverflow289825.exists_flat_lift_of_retraction`, `Mathoverflow289825.hasFlatLift_syzygy_iff_retraction`, `Mathoverflow289825.hasFlatLift_syzygy_iff_projective`): Given any exact sequence $0 \to M_0 \xrightarrow{i_0} P_1 \xrightarrow{d_1} P_0 \xrightarrow{\varepsilon} M_2 \to 0$ of $A$-modules with $P_0$ projective and $M_0$, $P_1/\mathrm{im}(i_0)$, $M_2$ flat over $A$, the $(R/I)$-module $N = M_0 \oplus P_1 \oplus P_0 \oplus M_2$ with $\bar{x}(m_0, p_1, p_0, m_2) = (0, i_0(m_0), d_1(p_1), \varepsilon(p_0))$ is flat over $R/I$, and admits a flat $R$-module lift $F$ (in any universe) satisfying $(R/I) \otimes_R F \cong N$ if and only if $i_0$ admits an $A$-linear retraction; when $P_1$ is also projective, this holds if and only if the first syzygy $P_1/\mathrm{im}(i_0)$ is projective over $A$ (equivalently, $\mathrm{pdim}_A(M_2) \le 1$).
2. **Explicit ZFC Boolean counterexample and unconditional disproof** (`Mathoverflow289825.boolSeq_module_flat`, `Mathoverflow289825.not_projective_of_finSupp_le_maximal`, `Mathoverflow289825.exists_counterexample_of_nonproj_ideal`, `Mathoverflow289825.exists_counterexample_small`, `Mathoverflow289825.mathoverflow_289825`): Over the countable-product Boolean ring $A = \prod_{n \in \mathbb{N}} \mathbb{F}_2$, every $A$-module is flat, yet an elementary even/odd support diagonalization proves that no maximal ideal $J \supseteq \bigoplus_{n \in \mathbb{N}} \mathbb{F}_2$ is projective. Applying the criterion to $0 \to \ker\pi_1 \hookrightarrow A^{(J)} \xrightarrow{\pi_1} A \twoheadrightarrow A/J \to 0$ produces a flat $(R/I)$-module with no flat $R$-lift in any universe `Type w`, and transporting along `ULift` disproves general flat lifting across every pair of universe levels `(u, v)`.

## Repository Layout

- `Mathoverflow289825.lean` — complete 2,244-line self-contained Lean 4 proof (7 minimal Mathlib imports; zero `sorry`, zero `decide` or `native_decide`, zero `maxHeartbeats` overrides; depends only on `[propext, Classical.choice, Quot.sound]`).
- `Challenge.lean`, `Solution.lean`, `comparator.json` — pure-Mathlib 39-line specification and kernel `comparator` configuration for `Mathoverflow289825.mathoverflow_289825` and `Mathoverflow289825.exists_counterexample_small`.
- `paper/mathoverflow_289825.tex`, `paper/mathoverflow_289825.pdf` — self-contained AMS LaTeX paper including Noetherian regular ($k[y,z,x]/(x^3)$) and flat-contramodule ($A[[x]]$) corollaries and declaration-level Lean 4 alignment table.
- `formalization.yaml` — Palomar `v0.4` formalization metadata.

## Build and Verification

Requires `leanprover/lean4:v4.35.0-rc2` (matching Mathlib `v4.35.0-rc2`):

```bash
lake exe cache get
lake build
ruby scripts/validate-formalization.rb
python3 scripts/check-lean-sources.py
```

## Authors and License

- **Authors**: Shubham Milind Phal and Gemini (Google DeepMind)
- **Responsible Maintainer**: Shubham Milind Phal
- **License**: Apache License 2.0 (`LICENSE`). Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate).

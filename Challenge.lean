module

public import Mathlib.RingTheory.Flat.Tensor
public import Mathlib.RingTheory.Ideal.Quotient.Operations

@[expose] public section

namespace Mathoverflow289825

open TensorProduct

universe u v w

/-- Extension of scalars from some flat module over the original ring gives the
prescribed module, up to linear isomorphism over the quotient ring. -/
def HasFlatLift (R : Type u) [CommRing R] (I : Ideal R)
    (N : Type v) [AddCommGroup N] [Module (R ⧸ I) N] : Prop :=
  ∃ (F : Type (max u v)) (_ : AddCommGroup F) (_ : Module R F),
    Module.Flat R F ∧ Nonempty (((R ⧸ I) ⊗[R] F) ≃ₗ[R ⧸ I] N)

/-- Small (`Type 0`) counterexample to flat lifting over ring quotients, ruling out flat lifts in
every universe `Type w`. -/
theorem exists_counterexample_small :
    ∃ (R0 : Type) (_ : CommRing R0) (I0 : Ideal R0)
      (N0 : Type) (_ : AddCommGroup N0) (_ : Module (R0 ⧸ I0) N0),
      Module.Flat (R0 ⧸ I0) N0 ∧
      ∀ (F : Type w) [AddCommGroup F] [Module R0 F],
        Module.Flat R0 F → IsEmpty (((R0 ⧸ I0) ⊗[R0] F) ≃ₗ[R0 ⧸ I0] N0) := by
  sorry

/-- Disproof of MathOverflow 289825 across all universe levels `u` and `v`: not every flat module
over a quotient of a commutative ring lifts to a flat module over the ambient ring. -/
theorem mathoverflow_289825 :
    ¬ (∀ (R : Type u) [CommRing R] (I : Ideal R)
        (N : Type v) [AddCommGroup N] [Module (R ⧸ I) N],
        Module.Flat (R ⧸ I) N → HasFlatLift R I N) := by
  sorry

end Mathoverflow289825

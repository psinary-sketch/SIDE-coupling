/-
  SIDE-coupling v0.1

  Formalises the open formalization targets of MATTER_AS_ARITHMETIC §V.2
  Item 7:
   (i) Class A ↔ Class C coupling map — `Coupling` structure with
       `primitive_preserving` axiom + `coupling_preserves_accessibility`
       theorem (Coupling.lean)
  (ii) Local-α projection theorem — `LocalObserver` structure with
       `primitiveOnly` axiom + `local_alpha_is_primitive_projection`
       theorem (Projection.lean)

  Plus a `FaithfulCoupling` extension that closes the iff direction for the
  coupled-observer setting, and the synthesis bridge theorem connecting
  source-darkness to image-undetection.

  Vanilla Lean 4, no Mathlib, no sorry, no axioms.

  Federation kernel.  Does not depend on, and is not depended on by, any
  other SIDE kernel.  Content is parametric; instantiation to concrete
  Class A (ℤ-arithmetic) and Class C (SU(N)-gauge) is subsequent work.
-/

import SIDECoupling.AbstractSubstrate
import SIDECoupling.Coupling
import SIDECoupling.Projection

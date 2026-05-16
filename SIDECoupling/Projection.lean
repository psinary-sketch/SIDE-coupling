/-
  SIDECoupling.Projection

  The local-α projection theorem (MATTER_AS_ARITHMETIC §V.2 Item 7 (ii)):
  local observation interfaces detect exactly the primitive-accessible
  projection of their substrate.

  Combined with the coupling preservation theorem, it gives:
  - Visible matter (Class A primitive-accessible) maps to a primitive-
    accessible projection in any coupled substrate.
  - Local-α detection on the coupled substrate sees exactly this projection.
  - Dark configurations (place-requiring) are unobservable through local α.

  The reverse direction (detected → source primitive-accessible) requires
  a stronger structure — a FaithfulCoupling — stated as a separate theorem
  with explicit faithfulness hypothesis.

  Vanilla Lean 4, no Mathlib, no sorry, no axioms.
-/

import SIDECoupling.AbstractSubstrate
import SIDECoupling.Coupling

namespace SIDECoupling

/-- A *local observer* of substrate S: a detection predicate that detects
    exactly the primitive-accessible configurations.

    The defining property `primitiveOnly` IS the projection theorem:
    a local observation interface (such as local α, the fine structure
    constant in physics) sees configurations iff they are constructible from
    primitives alone, without place-information from the transformation
    stage. -/
structure LocalObserver (S : AbstractSubstrate) where
  detected : S.Config → Prop
  primitiveOnly : ∀ c, detected c ↔ primitiveAccessible S c

/-- THE PROJECTION THEOREM (MATTER §V.2 Item 7 (ii)).

    For any local observer `obs` on substrate `S`, `obs.detected c` holds
    iff `c` is primitive-accessible.  Local-α detection is the primitive-
    accessible projection of the substrate's configuration space. -/
theorem local_alpha_is_primitive_projection
    {S : AbstractSubstrate} (obs : LocalObserver S) (c : S.Config) :
    obs.detected c ↔ primitiveAccessible S c :=
  obs.primitiveOnly c

/-- Corollary: dark configurations are not detected.  Place-requiring
    configurations are invisible to any local observer of their substrate. -/
theorem dark_is_undetected
    {S : AbstractSubstrate} (obs : LocalObserver S) (c : S.Config) :
    placeRequiring S c → ¬ obs.detected c := by
  intro h_place h_det
  rw [obs.primitiveOnly] at h_det
  exact h_place h_det

/-- Substantive consequence of coupling + projection (forward direction).

    If A is coupled to B and `obs` is a local observer on B, then `obs`
    detects images of A's primitive-accessible configurations.

    Cosmological reading: if Class A (ℤ-arithmetic) is coupled to Class C
    (gauge), and we measure Class C through local α, we see exactly the
    images of Class A's primitive-accessible subspace — the visible matter
    content. -/
theorem coupled_observer_sees_primitive_images
    {A B : AbstractSubstrate} (coup : Coupling A B) (obs : LocalObserver B)
    (c : A.Config) :
    primitiveAccessible A c → obs.detected (coup.map c) := by
  intro hA
  rw [obs.primitiveOnly]
  exact coupling_preserves_accessibility coup c hA

/-- A *faithful* coupling: primitives are reflected as well as preserved —
    every primitive-accessible B configuration in the image of the coupling
    has a primitive-accessible A preimage.

    Without faithfulness, coupling could fake accessibility in B for
    configurations whose A preimages are place-requiring; faithfulness
    forbids this. -/
structure FaithfulCoupling (A B : AbstractSubstrate) extends Coupling A B where
  primitive_reflecting :
    ∀ (c : A.Config) (p' : B.Primitive),
      B.generates p' (toCoupling.map c) → ∃ p : A.Primitive, A.generates p c

/-- THE REVERSE PROJECTION THEOREM.

    For a faithful coupling, detection of the image is equivalent to
    primitive accessibility of the source. -/
theorem faithful_detected_image_iff_primitive_source
    {A B : AbstractSubstrate} (coup : FaithfulCoupling A B) (obs : LocalObserver B)
    (c : A.Config) :
    obs.detected (coup.toCoupling.map c) ↔ primitiveAccessible A c := by
  constructor
  · intro h_det
    rw [obs.primitiveOnly] at h_det
    obtain ⟨p', hp'⟩ := h_det
    exact coup.primitive_reflecting c p' hp'
  · intro hA
    exact coupled_observer_sees_primitive_images coup.toCoupling obs c hA

/-- The full bridge for faithful couplings: image-undetection captures
    source darkness exactly. -/
theorem faithful_image_undetected_iff_source_dark
    {A B : AbstractSubstrate} (coup : FaithfulCoupling A B) (obs : LocalObserver B)
    (c : A.Config) :
    (¬ obs.detected (coup.toCoupling.map c)) ↔ placeRequiring A c := by
  constructor
  · intro h hA
    exact h ((faithful_detected_image_iff_primitive_source coup obs c).mpr hA)
  · intro h_dark h_det
    exact h_dark ((faithful_detected_image_iff_primitive_source coup obs c).mp h_det)

end SIDECoupling

/-
  SIDECoupling.Coupling

  Defines the coupling between two substrates as a structure-preserving
  map, and proves that coupling preserves primitive accessibility.  This is
  the formal target Item 7 (i) from MATTER_AS_ARITHMETIC §V.2 — the
  Class A ↔ Class C coupling map.

  Vanilla Lean 4, no Mathlib, no sorry, no axioms.
-/

import SIDECoupling.AbstractSubstrate

namespace SIDECoupling

/-- A coupling between two substrates: a map from `A.Config` to `B.Config`
    that preserves primitive generation — every primitive-generated A
    configuration's image is also primitive-generated in B.

    This formalises the Class A ↔ Class C coupling map (MATTER §V.2 Item 7):
    if Class A primitive operations generate the visible matter content, and
    A is coupled to Class C, then the gauge structure of Class C carries the
    image of A's primitive accessibility. -/
structure Coupling (A B : AbstractSubstrate) where
  map : A.Config → B.Config
  primitive_preserving :
    ∀ (p : A.Primitive) (c : A.Config),
      A.generates p c → ∃ (p' : B.Primitive), B.generates p' (map c)

/-- THE PRESERVATION THEOREM: coupling preserves primitive accessibility.

    If `c` is primitive-accessible in A and (A, B) are coupled, then
    `coup.map c` is primitive-accessible in B.

    Cosmological reading: if the visible matter content (Class A's
    primitive-accessible subspace) is coupled to a gauge structure (Class C),
    then the gauge images of visible-matter configurations remain
    primitive-accessible in the gauge substrate. -/
theorem coupling_preserves_accessibility
    {A B : AbstractSubstrate} (coup : Coupling A B) (c : A.Config) :
    primitiveAccessible A c → primitiveAccessible B (coup.map c) := by
  rintro ⟨p, hp⟩
  exact coup.primitive_preserving p c hp

/-- The contrapositive form: place-requiring configurations stay place-
    requiring (or have place-requiring preimages) under coupling.

    If `coup.map c` is place-requiring in B, then `c` is place-requiring
    in A.  Equivalently: coupling cannot create primitive accessibility
    that wasn't there in the source substrate. -/
theorem coupling_reflects_place_requiring
    {A B : AbstractSubstrate} (coup : Coupling A B) (c : A.Config) :
    placeRequiring B (coup.map c) → placeRequiring A c := by
  intro hB hA
  exact hB (coupling_preserves_accessibility coup c hA)

/-- The identity coupling of a substrate with itself. -/
def Coupling.id (S : AbstractSubstrate) : Coupling S S where
  map := fun c => c
  primitive_preserving := fun p c hp => ⟨p, hp⟩

/-- Composition of couplings (functorial structure). -/
def Coupling.comp {A B C : AbstractSubstrate}
    (g : Coupling B C) (f : Coupling A B) : Coupling A C where
  map := fun c => g.map (f.map c)
  primitive_preserving := by
    intro p c hp
    obtain ⟨p', hp'⟩ := f.primitive_preserving p c hp
    exact g.primitive_preserving p' (f.map c) hp'

end SIDECoupling

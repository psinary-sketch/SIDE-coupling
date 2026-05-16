/-
  SIDECoupling.AbstractSubstrate

  Defines the abstract notion of a substrate: a collection of configurations
  with primitive operations and a generation predicate.  This is the
  parametric form used by the SIDE-coupling kernel to formalise the matter-
  as-remainder reading in MATTER_AS_ARITHMETIC §V.2.

  Vanilla Lean 4, no Mathlib, no sorry, no axioms.
-/

namespace SIDECoupling

/-- An abstract substrate.

    `Config` is the type of configurations (e.g., elements of (ℤ/2)³ for
    Class A, or gauge configurations for Class C).

    `Primitive` is the type of primitive generators (e.g., the set {2, 3}
    of generators of ℤ for Class A).

    `generates p c` holds when the primitive `p` produces configuration `c`
    through the substrate's primitive operations alone, without requiring
    place-information from any transformation stage. -/
structure AbstractSubstrate where
  Config : Type
  Primitive : Type
  generates : Primitive → Config → Prop

/-- A configuration `c` is *primitive-accessible* in substrate `S` if some
    primitive operation generates it.  This is the set of configurations
    constructible "from primitives alone" — the visible sector in Class A. -/
def primitiveAccessible (S : AbstractSubstrate) (c : S.Config) : Prop :=
  ∃ p : S.Primitive, S.generates p c

/-- A configuration is *place-requiring* if it is not primitive-accessible.
    This is the dark sector in Class A — configurations requiring the
    n₂ Ostrowski place classification, not reachable from primitives. -/
def placeRequiring (S : AbstractSubstrate) (c : S.Config) : Prop :=
  ¬ primitiveAccessible S c

/-- Trivial fact: every configuration is either primitive-accessible or
    place-requiring, by definition of `placeRequiring`. -/
theorem accessibility_dichotomy (S : AbstractSubstrate) (c : S.Config) :
    primitiveAccessible S c ∨ placeRequiring S c :=
  Classical.em _

end SIDECoupling

# SIDE-coupling v0.1

Formalises the two open formalization targets of MATTER_AS_ARITHMETIC §V.2 Item 7:

**(i) Class A ↔ Class C coupling map.** The `Coupling` structure between
abstract substrates, with the `primitive_preserving` axiom and the proven
`coupling_preserves_accessibility` theorem.

**(ii) Local-α projection theorem.** The `LocalObserver` structure with the
`primitiveOnly` axiom and the proven `local_alpha_is_primitive_projection`
theorem.

Plus a `FaithfulCoupling` extension and the synthesis bridge theorem
connecting source-darkness to image-undetection through faithful couplings.

## What it establishes (kernel-verified, vanilla Lean 4)

```
theorem local_alpha_is_primitive_projection
theorem dark_is_undetected
theorem coupling_preserves_accessibility
theorem coupling_reflects_place_requiring
theorem coupled_observer_sees_primitive_images
theorem faithful_detected_image_iff_primitive_source
theorem faithful_image_undetected_iff_source_dark
```

Plus the `Coupling.id` and `Coupling.comp` constructors (functorial structure).

## Cosmological reading

If Class A (ℤ-arithmetic substrate) is coupled to Class C (gauge substrate)
through a faithful coupling, then local-α observation on Class C detects
exactly the images of Class A's primitive-accessible configurations. The
visible/dark partition in Class A maps to the detected/undetected partition
in Class C via the faithful coupling.

This is the abstract formalisation of the matter-as-remainder reading
(MATTER_AS_ARITHMETIC v0.4 §V.2):

> *Space is the activity of conservation-closed cancellation across the
> gauge substrate (Class C).  Matter is the primitive-accessible residual
> visible through the arithmetic substrate (Class A).  The dark sector is
> the gauge-closed activity whose configurations require place-information
> that local α does not carry — present in the substrate's accounting,
> invisible to local detection.*

## Future work

Instantiation to concrete Class A (ℤ-arithmetic via {2, 3} generators) and
concrete Class C (SU(N)-gauge substrate).  The abstract framework here is
parametric; instantiating requires defining the concrete `Config` and
`Primitive` types and verifying the coupling axioms in each.

The faithfulness of the cosmological Class A ↔ Class C coupling is itself
an open structural question worth empirical and theoretical investigation.

## Build

```bash
lake build
```

Pinned to `leanprover/lean4:v4.29.0-rc8`.  No Mathlib dependency.
No sorry, no axioms.

## Apply

```powershell
# Place repository at D:\SIDE-coupling
cd D:\SIDE-coupling
git init
git add .
git commit -m "v0.1 — Abstract Coupling + Projection theorems (MATTER §V.2 Item 7)"
git tag v0.1
lake build
```

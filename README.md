# SIDE-coupling v0.1

SIDE-coupling compiles a Coupling structure between arbitrary abstract substrates, its faithful form and a local observer, with two statements on primitive accessibility. Statements at 42b5e4e:

    theorem coupling_preserves_accessibility {A B : AbstractSubstrate} (coup : Coupling A B) (c : A.Config) : primitiveAccessible A c → primitiveAccessible B (coup.map c) (SIDECoupling/Coupling.lean :39)
    theorem faithful_detected_image_iff_primitive_source {A B : AbstractSubstrate} (coup : FaithfulCoupling A B) (obs : LocalObserver B) (c : A.Config) : obs.detected (coup.toCoupling.map c) ↔ primitiveAccessible A c (SIDECoupling/Projection.lean :90)

Both hold over arbitrary substrates. The readings as the Class A and Class C coupling and as local alpha are the paper's targets: no statement names them.

Plus a `FaithfulCoupling` extension and the synthesis bridge theorem
connecting source-darkness to image-undetection through faithful couplings.

## What it establishes (kernel-verified, vanilla Lean 4)

```
theorem dark_is_undetected
theorem coupling_reflects_place_requiring
theorem coupled_observer_sees_primitive_images
theorem faithful_detected_image_iff_primitive_source
theorem faithful_image_undetected_iff_source_dark
```

## Cosmological reading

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

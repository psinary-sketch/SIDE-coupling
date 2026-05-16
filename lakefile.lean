import Lake
open Lake DSL

package «side-coupling» where

@[default_target]
lean_lib SIDECoupling where
  globs := #[.submodules `SIDECoupling]

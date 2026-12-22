module
prelude
public import Trusted.MirSemantics

@[expose] public section

namespace Spec

open Trusted.MirAst Trusted.MirSemantics

def specs : SpecsV2 :=
  { safety := fun _ _ => True
    property := fun _ => True }

end Spec

end

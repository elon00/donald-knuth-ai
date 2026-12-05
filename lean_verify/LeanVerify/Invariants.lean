import LeanVerify.Transitions
namespace LeanVerify
def donald_knuth_aiCurvePrice (supply : Nat) : Nat :=
  donald_knuth_aiInitialPrice + donald_knuth_aiSlope * supply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def harold_varmus_aiCurvePrice (supply : Nat) : Nat :=
  harold_varmus_aiInitialPrice + harold_varmus_aiSlope * supply
end LeanVerify

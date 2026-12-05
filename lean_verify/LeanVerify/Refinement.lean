import LeanVerify.Correctness
namespace LeanVerify
def harold_varmus_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (harold_varmus_aiDisburse harold_varmus_aiInitReserve 7 200).isSome = true := by decide
example : harold_varmus_aiDisburse harold_varmus_aiInitReserve 9 200 = none := by decide
example : harold_varmus_aiDisburse harold_varmus_aiInitReserve 7 600 = none := by decide
end LeanVerify

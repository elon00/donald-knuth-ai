import LeanVerify.Correctness
namespace LeanVerify
def donald_knuth_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (donald_knuth_aiDisburse donald_knuth_aiInitReserve 7 200).isSome = true := by decide
example : donald_knuth_aiDisburse donald_knuth_aiInitReserve 9 200 = none := by decide
example : donald_knuth_aiDisburse donald_knuth_aiInitReserve 7 600 = none := by decide
end LeanVerify

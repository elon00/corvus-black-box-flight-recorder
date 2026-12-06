import LeanVerify.Correctness
namespace LeanVerify
def corvus_black_box_flight_recorderInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (corvus_black_box_flight_recorderMint corvus_black_box_flight_recorderInit 2 (2 * corvus_black_box_flight_recorderUnitCostWei)).isSome = true := by decide
example : corvus_black_box_flight_recorderMint { corvus_black_box_flight_recorderInit with locked := 2 } 1 corvus_black_box_flight_recorderUnitCostWei = none := by decide
example : corvus_black_box_flight_recorderAcceptOwner corvus_black_box_flight_recorderInit 0 = none := by decide
end LeanVerify

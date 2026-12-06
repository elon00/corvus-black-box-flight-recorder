-- Grounded in corvus-black-box-flight-recorder (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def corvus_black_box_flight_recorderUnitCostWei : Nat := 100000
def corvus_black_box_flight_recorderMaxCap : Nat := 10000
def corvus_black_box_flight_recorderDecimals : Nat := 18
inductive CorvusBlackBoxFlightRecorderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

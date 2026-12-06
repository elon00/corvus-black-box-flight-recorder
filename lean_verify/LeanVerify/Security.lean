import LeanVerify.Invariants
namespace LeanVerify
theorem corvus_black_box_flight_recorder_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : corvus_black_box_flight_recorderMint st amt val = none := by
  simp [corvus_black_box_flight_recorderMint, hLock]

theorem corvus_black_box_flight_recorder_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * corvus_black_box_flight_recorderUnitCostWei) : corvus_black_box_flight_recorderMint st amt val = none := by
  unfold corvus_black_box_flight_recorderMint
  simp [Nat.not_le_of_lt hUnder]

theorem corvus_black_box_flight_recorder_zero_owner_rejected (st : ContractState) :
    corvus_black_box_flight_recorderAcceptOwner st 0 = none := by
  simp [corvus_black_box_flight_recorderAcceptOwner]
end LeanVerify

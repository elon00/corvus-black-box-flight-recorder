import LeanVerify.State
namespace LeanVerify
def corvus_black_box_flight_recorderMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * corvus_black_box_flight_recorderUnitCostWei then none
  else if st.totalSupply + amount > corvus_black_box_flight_recorderMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def corvus_black_box_flight_recorderAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify

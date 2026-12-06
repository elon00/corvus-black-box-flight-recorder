import LeanVerify.Transitions
namespace LeanVerify
def corvus_black_box_flight_recorderSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= corvus_black_box_flight_recorderMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

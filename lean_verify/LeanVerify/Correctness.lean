import LeanVerify.Security
namespace LeanVerify
theorem corvus_black_box_flight_recorder_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : corvus_black_box_flight_recorderMint st amt val = some st') :
    st'.totalSupply <= corvus_black_box_flight_recorderMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold corvus_black_box_flight_recorderMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem corvus_black_box_flight_recorder_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : corvus_black_box_flight_recorderMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold corvus_black_box_flight_recorderMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

import LeanVerify.Security
namespace LeanVerify
theorem spin_foam_validator_net_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : spin_foam_validator_netMint st amt val = some st') :
    st'.totalSupply <= spin_foam_validator_netMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold spin_foam_validator_netMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem spin_foam_validator_net_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : spin_foam_validator_netMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold spin_foam_validator_netMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

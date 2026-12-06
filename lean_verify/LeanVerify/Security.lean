import LeanVerify.Invariants
namespace LeanVerify
theorem spin_foam_validator_net_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spin_foam_validator_netMint st amt val = none := by
  simp [spin_foam_validator_netMint, hLock]

theorem spin_foam_validator_net_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spin_foam_validator_netUnitCostWei) : spin_foam_validator_netMint st amt val = none := by
  unfold spin_foam_validator_netMint
  simp [Nat.not_le_of_lt hUnder]

theorem spin_foam_validator_net_zero_owner_rejected (st : ContractState) :
    spin_foam_validator_netAcceptOwner st 0 = none := by
  simp [spin_foam_validator_netAcceptOwner]
end LeanVerify

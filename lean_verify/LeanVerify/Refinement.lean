import LeanVerify.Correctness
namespace LeanVerify
def spin_foam_validator_netInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spin_foam_validator_netMint spin_foam_validator_netInit 2 (2 * spin_foam_validator_netUnitCostWei)).isSome = true := by decide
example : spin_foam_validator_netMint { spin_foam_validator_netInit with locked := 2 } 1 spin_foam_validator_netUnitCostWei = none := by decide
example : spin_foam_validator_netAcceptOwner spin_foam_validator_netInit 0 = none := by decide
end LeanVerify

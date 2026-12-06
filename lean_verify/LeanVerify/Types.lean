-- Grounded in spin-foam-validator-net (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spin_foam_validator_netUnitCostWei : Nat := 100000
def spin_foam_validator_netMaxCap : Nat := 10000
def spin_foam_validator_netDecimals : Nat := 18
inductive SpinFoamValidatorNetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in revive (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reviveUnitCostWei : Nat := 1
def reviveMaxCap : Nat := 10000
def reviveDecimals : Nat := 9
inductive ReviveErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

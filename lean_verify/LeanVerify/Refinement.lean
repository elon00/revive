import LeanVerify.Correctness
namespace LeanVerify
def reviveInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reviveMint reviveInit 2 (2 * reviveUnitCostWei)).isSome = true := by decide
example : reviveMint { reviveInit with locked := 2 } 1 reviveUnitCostWei = none := by decide
example : reviveAcceptOwner reviveInit 0 = none := by decide
end LeanVerify

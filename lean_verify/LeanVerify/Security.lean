import LeanVerify.Invariants
namespace LeanVerify
theorem revive_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reviveMint st amt val = none := by
  simp [reviveMint, hLock]

theorem revive_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reviveUnitCostWei) : reviveMint st amt val = none := by
  unfold reviveMint
  simp [Nat.not_le_of_lt hUnder]

theorem revive_zero_owner_rejected (st : ContractState) :
    reviveAcceptOwner st 0 = none := by
  simp [reviveAcceptOwner]
end LeanVerify

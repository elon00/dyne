import LeanVerify.Invariants
namespace LeanVerify
theorem dyne_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dyneMint st amt val = none := by
  simp [dyneMint, hLock]

theorem dyne_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dyneUnitCostWei) : dyneMint st amt val = none := by
  unfold dyneMint
  simp [Nat.not_le_of_lt hUnder]

theorem dyne_zero_owner_rejected (st : ContractState) :
    dyneAcceptOwner st 0 = none := by
  simp [dyneAcceptOwner]
end LeanVerify

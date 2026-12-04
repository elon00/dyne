import LeanVerify.Correctness
namespace LeanVerify
def dyneInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dyneMint dyneInit 2 (2 * dyneUnitCostWei)).isSome = true := by decide
example : dyneMint { dyneInit with locked := 2 } 1 dyneUnitCostWei = none := by decide
example : dyneAcceptOwner dyneInit 0 = none := by decide
end LeanVerify

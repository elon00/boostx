import LeanVerify.Correctness
namespace LeanVerify
def boostxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (boostxMint boostxInit 2 (2 * boostxUnitCostWei)).isSome = true := by decide
example : boostxMint { boostxInit with locked := 2 } 1 boostxUnitCostWei = none := by decide
example : boostxAcceptOwner boostxInit 0 = none := by decide
end LeanVerify

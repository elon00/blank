import LeanVerify.Correctness
namespace LeanVerify
def blankInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blankMint blankInit 2 (2 * blankUnitCostWei)).isSome = true := by decide
example : blankMint { blankInit with locked := 2 } 1 blankUnitCostWei = none := by decide
example : blankAcceptOwner blankInit 0 = none := by decide
end LeanVerify

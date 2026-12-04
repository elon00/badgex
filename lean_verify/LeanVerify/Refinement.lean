import LeanVerify.Correctness
namespace LeanVerify
def badgexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (badgexMint badgexInit 2 (2 * badgexUnitCostWei)).isSome = true := by decide
example : badgexMint { badgexInit with locked := 2 } 1 badgexUnitCostWei = none := by decide
example : badgexAcceptOwner badgexInit 0 = none := by decide
end LeanVerify

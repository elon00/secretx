import LeanVerify.Correctness
namespace LeanVerify
def secretxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (secretxMint secretxInit 2 (2 * secretxUnitCostWei)).isSome = true := by decide
example : secretxMint { secretxInit with locked := 2 } 1 secretxUnitCostWei = none := by decide
example : secretxAcceptOwner secretxInit 0 = none := by decide
end LeanVerify

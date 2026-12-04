import LeanVerify.Correctness
namespace LeanVerify
def apexxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (apexxMint apexxInit 2 (2 * apexxUnitCostWei)).isSome = true := by decide
example : apexxMint { apexxInit with locked := 2 } 1 apexxUnitCostWei = none := by decide
example : apexxAcceptOwner apexxInit 0 = none := by decide
end LeanVerify

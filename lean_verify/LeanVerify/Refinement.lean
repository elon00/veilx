import LeanVerify.Correctness
namespace LeanVerify
def veilxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veilxMint veilxInit 2 (2 * veilxUnitCostWei)).isSome = true := by decide
example : veilxMint { veilxInit with locked := 2 } 1 veilxUnitCostWei = none := by decide
example : veilxAcceptOwner veilxInit 0 = none := by decide
end LeanVerify

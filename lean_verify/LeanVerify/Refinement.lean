import LeanVerify.Correctness
namespace LeanVerify
def henryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (henryMint henryInit 2 (2 * henryUnitCostWei)).isSome = true := by decide
example : henryMint { henryInit with locked := 2 } 1 henryUnitCostWei = none := by decide
example : henryAcceptOwner henryInit 0 = none := by decide
end LeanVerify

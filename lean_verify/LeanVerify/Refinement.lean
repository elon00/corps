import LeanVerify.Correctness
namespace LeanVerify
def corpsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (corpsMint corpsInit 2 (2 * corpsUnitCostWei)).isSome = true := by decide
example : corpsMint { corpsInit with locked := 2 } 1 corpsUnitCostWei = none := by decide
example : corpsAcceptOwner corpsInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def namexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (namexMint namexInit 2 (2 * namexUnitCostWei)).isSome = true := by decide
example : namexMint { namexInit with locked := 2 } 1 namexUnitCostWei = none := by decide
example : namexAcceptOwner namexInit 0 = none := by decide
end LeanVerify

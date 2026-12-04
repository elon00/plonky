import LeanVerify.Correctness
namespace LeanVerify
def plonkyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (plonkyMint plonkyInit 2 (2 * plonkyUnitCostWei)).isSome = true := by decide
example : plonkyMint { plonkyInit with locked := 2 } 1 plonkyUnitCostWei = none := by decide
example : plonkyAcceptOwner plonkyInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def glintInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (glintMint glintInit 2 (2 * glintUnitCostWei)).isSome = true := by decide
example : glintMint { glintInit with locked := 2 } 1 glintUnitCostWei = none := by decide
example : glintAcceptOwner glintInit 0 = none := by decide
end LeanVerify

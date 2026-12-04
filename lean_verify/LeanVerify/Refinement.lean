import LeanVerify.Correctness
namespace LeanVerify
def intelleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (intelleMint intelleInit 2 (2 * intelleUnitCostWei)).isSome = true := by decide
example : intelleMint { intelleInit with locked := 2 } 1 intelleUnitCostWei = none := by decide
example : intelleAcceptOwner intelleInit 0 = none := by decide
end LeanVerify

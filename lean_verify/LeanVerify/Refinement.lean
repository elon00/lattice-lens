import LeanVerify.Correctness
namespace LeanVerify
def lattice_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lattice_lensMint lattice_lensInit 2 (2 * lattice_lensUnitCostWei)).isSome = true := by decide
example : lattice_lensMint { lattice_lensInit with locked := 2 } 1 lattice_lensUnitCostWei = none := by decide
example : lattice_lensAcceptOwner lattice_lensInit 0 = none := by decide
end LeanVerify

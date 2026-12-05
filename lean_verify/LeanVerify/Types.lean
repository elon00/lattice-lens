-- Grounded in lattice-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lattice_lensUnitCostWei : Nat := 100000
def lattice_lensMaxCap : Nat := 10000
def lattice_lensDecimals : Nat := 18
inductive LatticeLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem lattice_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lattice_lensMint st amt val = none := by
  simp [lattice_lensMint, hLock]

theorem lattice_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lattice_lensUnitCostWei) : lattice_lensMint st amt val = none := by
  unfold lattice_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem lattice_lens_zero_owner_rejected (st : ContractState) :
    lattice_lensAcceptOwner st 0 = none := by
  simp [lattice_lensAcceptOwner]
end LeanVerify

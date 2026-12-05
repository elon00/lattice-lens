import LeanVerify.Transitions
namespace LeanVerify
def lattice_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lattice_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

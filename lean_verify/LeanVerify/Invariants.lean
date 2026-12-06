import LeanVerify.Transitions
namespace LeanVerify
def solcx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solcx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

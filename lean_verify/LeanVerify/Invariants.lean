import LeanVerify.Transitions
namespace LeanVerify
def mempoolx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mempoolx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

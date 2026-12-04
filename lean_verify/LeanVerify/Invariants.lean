import LeanVerify.Transitions
namespace LeanVerify
def pq_rdl_blockchainSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pq_rdl_blockchainMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

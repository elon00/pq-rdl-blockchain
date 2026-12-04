import LeanVerify.Security
namespace LeanVerify
theorem pq_rdl_blockchain_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pq_rdl_blockchainMint st amt val = some st') :
    st'.totalSupply <= pq_rdl_blockchainMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pq_rdl_blockchainMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pq_rdl_blockchain_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pq_rdl_blockchainMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pq_rdl_blockchainMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

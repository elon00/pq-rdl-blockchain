import LeanVerify.Invariants
namespace LeanVerify
theorem pq_rdl_blockchain_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pq_rdl_blockchainMint st amt val = none := by
  simp [pq_rdl_blockchainMint, hLock]

theorem pq_rdl_blockchain_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pq_rdl_blockchainUnitCostWei) : pq_rdl_blockchainMint st amt val = none := by
  unfold pq_rdl_blockchainMint
  simp [Nat.not_le_of_lt hUnder]

theorem pq_rdl_blockchain_zero_owner_rejected (st : ContractState) :
    pq_rdl_blockchainAcceptOwner st 0 = none := by
  simp [pq_rdl_blockchainAcceptOwner]
end LeanVerify

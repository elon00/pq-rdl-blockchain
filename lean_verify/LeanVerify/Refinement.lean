import LeanVerify.Correctness
namespace LeanVerify
def pq_rdl_blockchainInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pq_rdl_blockchainMint pq_rdl_blockchainInit 2 (2 * pq_rdl_blockchainUnitCostWei)).isSome = true := by decide
example : pq_rdl_blockchainMint { pq_rdl_blockchainInit with locked := 2 } 1 pq_rdl_blockchainUnitCostWei = none := by decide
example : pq_rdl_blockchainAcceptOwner pq_rdl_blockchainInit 0 = none := by decide
end LeanVerify

-- Grounded in pq-rdl-blockchain (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, crates/rdl-node/src/main.rs)
namespace LeanVerify
def pq_rdl_blockchainUnitCostWei : Nat := 100000
def pq_rdl_blockchainMaxCap : Nat := 10000
def pq_rdl_blockchainDecimals : Nat := 9
inductive PqRdlBlockchainErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

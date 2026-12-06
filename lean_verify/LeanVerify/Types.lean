-- Grounded in wormhole-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wormhole_gateUnitCostWei : Nat := 100000
def wormhole_gateMaxCap : Nat := 10000
def wormhole_gateDecimals : Nat := 18
inductive WormholeGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

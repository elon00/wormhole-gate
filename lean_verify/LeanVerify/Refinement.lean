import LeanVerify.Correctness
namespace LeanVerify
def wormhole_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wormhole_gateMint wormhole_gateInit 2 (2 * wormhole_gateUnitCostWei)).isSome = true := by decide
example : wormhole_gateMint { wormhole_gateInit with locked := 2 } 1 wormhole_gateUnitCostWei = none := by decide
example : wormhole_gateAcceptOwner wormhole_gateInit 0 = none := by decide
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem wormhole_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wormhole_gateMint st amt val = none := by
  simp [wormhole_gateMint, hLock]

theorem wormhole_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wormhole_gateUnitCostWei) : wormhole_gateMint st amt val = none := by
  unfold wormhole_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem wormhole_gate_zero_owner_rejected (st : ContractState) :
    wormhole_gateAcceptOwner st 0 = none := by
  simp [wormhole_gateAcceptOwner]
end LeanVerify

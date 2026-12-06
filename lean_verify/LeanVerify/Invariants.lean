import LeanVerify.Transitions
namespace LeanVerify
def wormhole_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wormhole_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

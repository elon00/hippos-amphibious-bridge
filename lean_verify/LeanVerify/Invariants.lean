import LeanVerify.Transitions
namespace LeanVerify
def hippos_amphibious_bridgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hippos_amphibious_bridgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

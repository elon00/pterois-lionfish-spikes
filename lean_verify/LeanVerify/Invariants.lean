import LeanVerify.Transitions
namespace LeanVerify
def pterois_lionfish_spikesSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pterois_lionfish_spikesMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

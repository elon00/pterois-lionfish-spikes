import LeanVerify.Security
namespace LeanVerify
theorem pterois_lionfish_spikes_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pterois_lionfish_spikesMint st amt val = some st') :
    st'.totalSupply <= pterois_lionfish_spikesMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pterois_lionfish_spikesMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pterois_lionfish_spikes_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pterois_lionfish_spikesMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pterois_lionfish_spikesMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

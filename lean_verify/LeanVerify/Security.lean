import LeanVerify.Invariants
namespace LeanVerify
theorem pterois_lionfish_spikes_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pterois_lionfish_spikesMint st amt val = none := by
  simp [pterois_lionfish_spikesMint, hLock]

theorem pterois_lionfish_spikes_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pterois_lionfish_spikesUnitCostWei) : pterois_lionfish_spikesMint st amt val = none := by
  unfold pterois_lionfish_spikesMint
  simp [Nat.not_le_of_lt hUnder]

theorem pterois_lionfish_spikes_zero_owner_rejected (st : ContractState) :
    pterois_lionfish_spikesAcceptOwner st 0 = none := by
  simp [pterois_lionfish_spikesAcceptOwner]
end LeanVerify

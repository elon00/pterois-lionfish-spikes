import LeanVerify.Correctness
namespace LeanVerify
def pterois_lionfish_spikesInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pterois_lionfish_spikesMint pterois_lionfish_spikesInit 2 (2 * pterois_lionfish_spikesUnitCostWei)).isSome = true := by decide
example : pterois_lionfish_spikesMint { pterois_lionfish_spikesInit with locked := 2 } 1 pterois_lionfish_spikesUnitCostWei = none := by decide
example : pterois_lionfish_spikesAcceptOwner pterois_lionfish_spikesInit 0 = none := by decide
end LeanVerify

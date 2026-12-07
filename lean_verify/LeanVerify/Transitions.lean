import LeanVerify.State
namespace LeanVerify
def pterois_lionfish_spikesMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * pterois_lionfish_spikesUnitCostWei then none
  else if st.totalSupply + amount > pterois_lionfish_spikesMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def pterois_lionfish_spikesAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify

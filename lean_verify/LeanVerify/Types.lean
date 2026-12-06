-- Grounded in pterois-lionfish-spikes (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pterois_lionfish_spikesUnitCostWei : Nat := 100000
def pterois_lionfish_spikesMaxCap : Nat := 10000
def pterois_lionfish_spikesDecimals : Nat := 18
inductive PteroisLionfishSpikesErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

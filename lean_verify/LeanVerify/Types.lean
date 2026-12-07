-- Grounded in hippos-amphibious-bridge (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hippos_amphibious_bridgeUnitCostWei : Nat := 100000
def hippos_amphibious_bridgeMaxCap : Nat := 10000
def hippos_amphibious_bridgeDecimals : Nat := 18
inductive HipposAmphibiousBridgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

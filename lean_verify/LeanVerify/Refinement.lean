import LeanVerify.Correctness
namespace LeanVerify
def hippos_amphibious_bridgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hippos_amphibious_bridgeMint hippos_amphibious_bridgeInit 2 (2 * hippos_amphibious_bridgeUnitCostWei)).isSome = true := by decide
example : hippos_amphibious_bridgeMint { hippos_amphibious_bridgeInit with locked := 2 } 1 hippos_amphibious_bridgeUnitCostWei = none := by decide
example : hippos_amphibious_bridgeAcceptOwner hippos_amphibious_bridgeInit 0 = none := by decide
end LeanVerify

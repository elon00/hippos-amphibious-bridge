import LeanVerify.Invariants
namespace LeanVerify
theorem hippos_amphibious_bridge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hippos_amphibious_bridgeMint st amt val = none := by
  simp [hippos_amphibious_bridgeMint, hLock]

theorem hippos_amphibious_bridge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hippos_amphibious_bridgeUnitCostWei) : hippos_amphibious_bridgeMint st amt val = none := by
  unfold hippos_amphibious_bridgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem hippos_amphibious_bridge_zero_owner_rejected (st : ContractState) :
    hippos_amphibious_bridgeAcceptOwner st 0 = none := by
  simp [hippos_amphibious_bridgeAcceptOwner]
end LeanVerify

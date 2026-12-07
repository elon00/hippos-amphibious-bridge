import LeanVerify.Security
namespace LeanVerify
theorem hippos_amphibious_bridge_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hippos_amphibious_bridgeMint st amt val = some st') :
    st'.totalSupply <= hippos_amphibious_bridgeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hippos_amphibious_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hippos_amphibious_bridge_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hippos_amphibious_bridgeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hippos_amphibious_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

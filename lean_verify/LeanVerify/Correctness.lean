import LeanVerify.Security
namespace LeanVerify
theorem origin_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : originMint st amt val = some st') :
    st'.totalSupply <= originMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold originMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem origin_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : originMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold originMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

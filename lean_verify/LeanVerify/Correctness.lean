import LeanVerify.Security
namespace LeanVerify
theorem bionic_cochlea_stream_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bionic_cochlea_streamMint st amt val = some st') :
    st'.totalSupply <= bionic_cochlea_streamMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bionic_cochlea_streamMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bionic_cochlea_stream_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bionic_cochlea_streamMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bionic_cochlea_streamMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

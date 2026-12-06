import LeanVerify.Security
namespace LeanVerify
theorem egretta_white_ledger_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : egretta_white_ledgerMint st amt val = some st') :
    st'.totalSupply <= egretta_white_ledgerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold egretta_white_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem egretta_white_ledger_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : egretta_white_ledgerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold egretta_white_ledgerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

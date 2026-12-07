import LeanVerify.Invariants
namespace LeanVerify
theorem egretta_white_ledger_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : egretta_white_ledgerMint st amt val = none := by
  simp [egretta_white_ledgerMint, hLock]

theorem egretta_white_ledger_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * egretta_white_ledgerUnitCostWei) : egretta_white_ledgerMint st amt val = none := by
  unfold egretta_white_ledgerMint
  simp [Nat.not_le_of_lt hUnder]

theorem egretta_white_ledger_zero_owner_rejected (st : ContractState) :
    egretta_white_ledgerAcceptOwner st 0 = none := by
  simp [egretta_white_ledgerAcceptOwner]
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def egretta_white_ledgerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (egretta_white_ledgerMint egretta_white_ledgerInit 2 (2 * egretta_white_ledgerUnitCostWei)).isSome = true := by decide
example : egretta_white_ledgerMint { egretta_white_ledgerInit with locked := 2 } 1 egretta_white_ledgerUnitCostWei = none := by decide
example : egretta_white_ledgerAcceptOwner egretta_white_ledgerInit 0 = none := by decide
end LeanVerify

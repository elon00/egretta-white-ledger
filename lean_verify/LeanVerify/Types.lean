-- Grounded in egretta-white-ledger (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def egretta_white_ledgerUnitCostWei : Nat := 100000
def egretta_white_ledgerMaxCap : Nat := 10000
def egretta_white_ledgerDecimals : Nat := 18
inductive EgrettaWhiteLedgerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

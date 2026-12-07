import LeanVerify.Transitions
namespace LeanVerify
def egretta_white_ledgerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= egretta_white_ledgerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

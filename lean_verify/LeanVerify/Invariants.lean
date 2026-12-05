import LeanVerify.Transitions
namespace LeanVerify
def delphi_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= delphi_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

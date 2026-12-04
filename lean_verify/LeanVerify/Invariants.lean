import LeanVerify.Transitions
namespace LeanVerify
def lyricSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lyricMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

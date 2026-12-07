import LeanVerify.Transitions
namespace LeanVerify
def bionic_cochlea_streamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bionic_cochlea_streamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

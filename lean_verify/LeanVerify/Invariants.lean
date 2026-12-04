import LeanVerify.Transitions
namespace LeanVerify
def namexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= namexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

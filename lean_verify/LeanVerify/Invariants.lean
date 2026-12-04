import LeanVerify.Transitions
namespace LeanVerify
def fleetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fleetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

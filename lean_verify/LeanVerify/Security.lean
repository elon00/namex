import LeanVerify.Invariants
namespace LeanVerify
theorem namex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : namexMint st amt val = none := by
  simp [namexMint, hLock]

theorem namex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * namexUnitCostWei) : namexMint st amt val = none := by
  unfold namexMint
  simp [Nat.not_le_of_lt hUnder]

theorem namex_zero_owner_rejected (st : ContractState) :
    namexAcceptOwner st 0 = none := by
  simp [namexAcceptOwner]
end LeanVerify

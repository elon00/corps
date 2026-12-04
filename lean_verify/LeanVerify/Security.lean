import LeanVerify.Invariants
namespace LeanVerify
theorem corps_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : corpsMint st amt val = none := by
  simp [corpsMint, hLock]

theorem corps_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * corpsUnitCostWei) : corpsMint st amt val = none := by
  unfold corpsMint
  simp [Nat.not_le_of_lt hUnder]

theorem corps_zero_owner_rejected (st : ContractState) :
    corpsAcceptOwner st 0 = none := by
  simp [corpsAcceptOwner]
end LeanVerify

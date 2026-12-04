import LeanVerify.Invariants
namespace LeanVerify
theorem steadyx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : steadyxMint st amt val = none := by
  simp [steadyxMint, hLock]

theorem steadyx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * steadyxUnitCostWei) : steadyxMint st amt val = none := by
  unfold steadyxMint
  simp [Nat.not_le_of_lt hUnder]

theorem steadyx_zero_owner_rejected (st : ContractState) :
    steadyxAcceptOwner st 0 = none := by
  simp [steadyxAcceptOwner]
end LeanVerify

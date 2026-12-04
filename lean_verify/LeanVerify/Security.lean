import LeanVerify.Invariants
namespace LeanVerify
theorem predx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : predxMint st amt val = none := by
  simp [predxMint, hLock]

theorem predx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * predxUnitCostWei) : predxMint st amt val = none := by
  unfold predxMint
  simp [Nat.not_le_of_lt hUnder]

theorem predx_zero_owner_rejected (st : ContractState) :
    predxAcceptOwner st 0 = none := by
  simp [predxAcceptOwner]
end LeanVerify

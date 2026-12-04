import LeanVerify.Invariants
namespace LeanVerify
theorem origin_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : originMint st amt val = none := by
  simp [originMint, hLock]

theorem origin_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * originUnitCostWei) : originMint st amt val = none := by
  unfold originMint
  simp [Nat.not_le_of_lt hUnder]

theorem origin_zero_owner_rejected (st : ContractState) :
    originAcceptOwner st 0 = none := by
  simp [originAcceptOwner]
end LeanVerify

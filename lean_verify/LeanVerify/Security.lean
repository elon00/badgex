import LeanVerify.Invariants
namespace LeanVerify
theorem badgex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : badgexMint st amt val = none := by
  simp [badgexMint, hLock]

theorem badgex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * badgexUnitCostWei) : badgexMint st amt val = none := by
  unfold badgexMint
  simp [Nat.not_le_of_lt hUnder]

theorem badgex_zero_owner_rejected (st : ContractState) :
    badgexAcceptOwner st 0 = none := by
  simp [badgexAcceptOwner]
end LeanVerify

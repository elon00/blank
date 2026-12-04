import LeanVerify.Invariants
namespace LeanVerify
theorem blank_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blankMint st amt val = none := by
  simp [blankMint, hLock]

theorem blank_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blankUnitCostWei) : blankMint st amt val = none := by
  unfold blankMint
  simp [Nat.not_le_of_lt hUnder]

theorem blank_zero_owner_rejected (st : ContractState) :
    blankAcceptOwner st 0 = none := by
  simp [blankAcceptOwner]
end LeanVerify

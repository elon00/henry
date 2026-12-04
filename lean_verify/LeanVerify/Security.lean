import LeanVerify.Invariants
namespace LeanVerify
theorem henry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : henryMint st amt val = none := by
  simp [henryMint, hLock]

theorem henry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * henryUnitCostWei) : henryMint st amt val = none := by
  unfold henryMint
  simp [Nat.not_le_of_lt hUnder]

theorem henry_zero_owner_rejected (st : ContractState) :
    henryAcceptOwner st 0 = none := by
  simp [henryAcceptOwner]
end LeanVerify

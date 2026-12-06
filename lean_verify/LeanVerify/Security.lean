import LeanVerify.Invariants
namespace LeanVerify
theorem charity_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : charity_aiMint st amt val = none := by
  simp [charity_aiMint, hLock]

theorem charity_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * charity_aiUnitCostWei) : charity_aiMint st amt val = none := by
  unfold charity_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem charity_ai_zero_owner_rejected (st : ContractState) :
    charity_aiAcceptOwner st 0 = none := by
  simp [charity_aiAcceptOwner]
end LeanVerify

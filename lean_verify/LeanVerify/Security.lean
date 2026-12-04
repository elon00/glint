import LeanVerify.Invariants
namespace LeanVerify
theorem glint_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : glintMint st amt val = none := by
  simp [glintMint, hLock]

theorem glint_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * glintUnitCostWei) : glintMint st amt val = none := by
  unfold glintMint
  simp [Nat.not_le_of_lt hUnder]

theorem glint_zero_owner_rejected (st : ContractState) :
    glintAcceptOwner st 0 = none := by
  simp [glintAcceptOwner]
end LeanVerify

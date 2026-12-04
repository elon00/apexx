import LeanVerify.Invariants
namespace LeanVerify
theorem apexx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : apexxMint st amt val = none := by
  simp [apexxMint, hLock]

theorem apexx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * apexxUnitCostWei) : apexxMint st amt val = none := by
  unfold apexxMint
  simp [Nat.not_le_of_lt hUnder]

theorem apexx_zero_owner_rejected (st : ContractState) :
    apexxAcceptOwner st 0 = none := by
  simp [apexxAcceptOwner]
end LeanVerify

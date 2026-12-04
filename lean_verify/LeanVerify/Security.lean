import LeanVerify.Invariants
namespace LeanVerify
theorem boostx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : boostxMint st amt val = none := by
  simp [boostxMint, hLock]

theorem boostx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * boostxUnitCostWei) : boostxMint st amt val = none := by
  unfold boostxMint
  simp [Nat.not_le_of_lt hUnder]

theorem boostx_zero_owner_rejected (st : ContractState) :
    boostxAcceptOwner st 0 = none := by
  simp [boostxAcceptOwner]
end LeanVerify

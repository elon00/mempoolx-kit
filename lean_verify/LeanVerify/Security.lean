import LeanVerify.Invariants
namespace LeanVerify
theorem mempoolx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mempoolx_kitMint st amt val = none := by
  simp [mempoolx_kitMint, hLock]

theorem mempoolx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mempoolx_kitUnitCostWei) : mempoolx_kitMint st amt val = none := by
  unfold mempoolx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem mempoolx_kit_zero_owner_rejected (st : ContractState) :
    mempoolx_kitAcceptOwner st 0 = none := by
  simp [mempoolx_kitAcceptOwner]
end LeanVerify

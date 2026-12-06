import LeanVerify.Correctness
namespace LeanVerify
def mempoolx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mempoolx_kitMint mempoolx_kitInit 2 (2 * mempoolx_kitUnitCostWei)).isSome = true := by decide
example : mempoolx_kitMint { mempoolx_kitInit with locked := 2 } 1 mempoolx_kitUnitCostWei = none := by decide
example : mempoolx_kitAcceptOwner mempoolx_kitInit 0 = none := by decide
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem veilx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veilxMint st amt val = none := by
  simp [veilxMint, hLock]

theorem veilx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veilxUnitCostWei) : veilxMint st amt val = none := by
  unfold veilxMint
  simp [Nat.not_le_of_lt hUnder]

theorem veilx_zero_owner_rejected (st : ContractState) :
    veilxAcceptOwner st 0 = none := by
  simp [veilxAcceptOwner]
end LeanVerify

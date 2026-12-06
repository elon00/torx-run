import LeanVerify.Invariants
namespace LeanVerify
theorem torx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : torx_runMint st amt val = none := by
  simp [torx_runMint, hLock]

theorem torx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * torx_runUnitCostWei) : torx_runMint st amt val = none := by
  unfold torx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem torx_run_zero_owner_rejected (st : ContractState) :
    torx_runAcceptOwner st 0 = none := by
  simp [torx_runAcceptOwner]
end LeanVerify

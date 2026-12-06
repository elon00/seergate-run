import LeanVerify.Invariants
namespace LeanVerify
theorem seergate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : seergate_runMint st amt val = none := by
  simp [seergate_runMint, hLock]

theorem seergate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * seergate_runUnitCostWei) : seergate_runMint st amt val = none := by
  unfold seergate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem seergate_run_zero_owner_rejected (st : ContractState) :
    seergate_runAcceptOwner st 0 = none := by
  simp [seergate_runAcceptOwner]
end LeanVerify

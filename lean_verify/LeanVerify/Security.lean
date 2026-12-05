import LeanVerify.Invariants
namespace LeanVerify
theorem delphi_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : delphi_runMint st amt val = none := by
  simp [delphi_runMint, hLock]

theorem delphi_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * delphi_runUnitCostWei) : delphi_runMint st amt val = none := by
  unfold delphi_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem delphi_run_zero_owner_rejected (st : ContractState) :
    delphi_runAcceptOwner st 0 = none := by
  simp [delphi_runAcceptOwner]
end LeanVerify

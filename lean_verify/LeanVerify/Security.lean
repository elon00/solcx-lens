import LeanVerify.Invariants
namespace LeanVerify
theorem solcx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solcx_lensMint st amt val = none := by
  simp [solcx_lensMint, hLock]

theorem solcx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solcx_lensUnitCostWei) : solcx_lensMint st amt val = none := by
  unfold solcx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem solcx_lens_zero_owner_rejected (st : ContractState) :
    solcx_lensAcceptOwner st 0 = none := by
  simp [solcx_lensAcceptOwner]
end LeanVerify

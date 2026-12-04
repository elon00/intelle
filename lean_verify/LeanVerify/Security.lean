import LeanVerify.Invariants
namespace LeanVerify
theorem intelle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : intelleMint st amt val = none := by
  simp [intelleMint, hLock]

theorem intelle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * intelleUnitCostWei) : intelleMint st amt val = none := by
  unfold intelleMint
  simp [Nat.not_le_of_lt hUnder]

theorem intelle_zero_owner_rejected (st : ContractState) :
    intelleAcceptOwner st 0 = none := by
  simp [intelleAcceptOwner]
end LeanVerify

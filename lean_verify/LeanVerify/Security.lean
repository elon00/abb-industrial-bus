import LeanVerify.Invariants
namespace LeanVerify
theorem abb_industrial_bus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : abb_industrial_busMint st amt val = none := by
  simp [abb_industrial_busMint, hLock]

theorem abb_industrial_bus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * abb_industrial_busUnitCostWei) : abb_industrial_busMint st amt val = none := by
  unfold abb_industrial_busMint
  simp [Nat.not_le_of_lt hUnder]

theorem abb_industrial_bus_zero_owner_rejected (st : ContractState) :
    abb_industrial_busAcceptOwner st 0 = none := by
  simp [abb_industrial_busAcceptOwner]
end LeanVerify

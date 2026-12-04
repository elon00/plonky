import LeanVerify.Invariants
namespace LeanVerify
theorem plonky_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : plonkyMint st amt val = none := by
  simp [plonkyMint, hLock]

theorem plonky_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * plonkyUnitCostWei) : plonkyMint st amt val = none := by
  unfold plonkyMint
  simp [Nat.not_le_of_lt hUnder]

theorem plonky_zero_owner_rejected (st : ContractState) :
    plonkyAcceptOwner st 0 = none := by
  simp [plonkyAcceptOwner]
end LeanVerify

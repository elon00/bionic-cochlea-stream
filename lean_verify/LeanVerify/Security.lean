import LeanVerify.Invariants
namespace LeanVerify
theorem bionic_cochlea_stream_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bionic_cochlea_streamMint st amt val = none := by
  simp [bionic_cochlea_streamMint, hLock]

theorem bionic_cochlea_stream_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bionic_cochlea_streamUnitCostWei) : bionic_cochlea_streamMint st amt val = none := by
  unfold bionic_cochlea_streamMint
  simp [Nat.not_le_of_lt hUnder]

theorem bionic_cochlea_stream_zero_owner_rejected (st : ContractState) :
    bionic_cochlea_streamAcceptOwner st 0 = none := by
  simp [bionic_cochlea_streamAcceptOwner]
end LeanVerify

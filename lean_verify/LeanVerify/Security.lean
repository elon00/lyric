import LeanVerify.Invariants
namespace LeanVerify
theorem lyric_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lyricMint st amt val = none := by
  simp [lyricMint, hLock]

theorem lyric_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lyricUnitCostWei) : lyricMint st amt val = none := by
  unfold lyricMint
  simp [Nat.not_le_of_lt hUnder]

theorem lyric_zero_owner_rejected (st : ContractState) :
    lyricAcceptOwner st 0 = none := by
  simp [lyricAcceptOwner]
end LeanVerify

-- Grounded in lyric (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lyricUnitCostWei : Nat := 1
def lyricMaxCap : Nat := 10000
def lyricDecimals : Nat := 9
inductive LyricErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

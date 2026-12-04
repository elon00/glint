-- Grounded in glint (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def glintUnitCostWei : Nat := 1
def glintMaxCap : Nat := 10000
def glintDecimals : Nat := 9
inductive GlintErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
